class StoresController < ApplicationController
  def show
    @store = Store.find(params[:id])
    @films = @store.films.preload(:language)
  end

  def index
    @stores = Store.all
  end
end
