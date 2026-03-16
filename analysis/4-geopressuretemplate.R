# See https://raphaelnussbaumer.com/GeoPressureManual/geopressuretemplate-workflow.html

library(GeoPressureR)

config_list <- yaml::yaml.load_file("config.yml", eval.expr = FALSE)
config_list <- yaml::read_yaml("config.yml", eval.expr = FALSE)
config_tibble <- tibble::as_tibble(config_list)

id <- "XEBD"
geopressuretemplate_tag(id)
geopressuretemplate_graph(id)
geopressuretemplate_pressurepath(id)



geopressuretemplate(id)

## Run workflow for all tags

list_id <- tail(names(yaml::yaml.load_file("config.yml", eval.expr = FALSE)), -1)
geopressuretemplate_config(list_id[[2]])

list_id <- c("XEB4","XEB9","XEBF")

job::job({
  for (id in list_id){
    cli::cli_h1("Run tag for {id}")
    geopressuretemplate_tag(id)
    geopressuretemplate_graph(id)
  }

  # Add wind
  for (id in list_id){
    cli::cli_h1("Run tag_download_wind for {id}")
    load(glue::glue("./data/interim/{id}.RData"))
    a<-tag_download_wind(tag)
  }

  # Run graph
  for (id in list_id){
    cli::cli_h1("Run graph for {id}")
    geopressuretemplate_graph(id)
  }

  # Run pressurepath
  for (id in list_id){
    cli::cli_h1("Run pressurepath for {id}")
    geopressuretemplate_pressurepath(id)
  }
})

job::job({geopressuretemplate_tag(id)})





load("/Users/yannrime/Library/CloudStorage/OneDrive-Personnel/postdoc/WBE_Wheatears/data/interim/XEBD.RData")
plot_path(path_most_likely)
geopressureviz(id)

