class CreateComments < ActiveRecord::Migration[8.0]
  def change
    create_table :comments do |t|
      t.references :user, index: true, null: false, foreign_key: true
      t.references :post, index: true, null: false, foreign_key: true
      t.text :text
      t.timestamps
    end
  end
end
