From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: fix start services
Date: Wed, 26 Oct 2022 12:22:46 +0000
Message-ID: <197893.c1291952064@nixpkgs.nixlore.dev>
In-Reply-To: <197893@nixpkgs.nixlore.dev>
References: <197893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197893#issuecomment-1291952064
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked with this revision https://github.com/mastodon/mastodon/commit/8f073818568b78b4adb858feb928b0da237d066a
Correct start service:
```
systemd[1]: Starting mastodon-init-dirs.service...
systemd[1]: mastodon-init-dirs.service: Deactivated successfully.
systemd[1]: Finished mastodon-init-dirs.service.
systemd[1]: Starting mastodon-init-db.service...
mastodon-init-db-start[24390]:    (0.5ms)  SELECT current_setting('server_version_num') AS v
mastodon-init-db-start[24390]:    (0.5ms)  SELECT pg_try_advisory_lock(5072919252516787455)
mastodon-init-db-start[24390]:    (2.3ms)  SELECT "schema_migrations"."version" FROM "schema_migrations" ORDER BY "schema_migrations"."version" ASC
mastodon-init-db-start[24390]: Migrating to RemoveFilteredLanguagesFromUsers (20220527114923)
mastodon-init-db-start[24390]: Chewy strategies stack: [2] <- bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]: == 20220527114923 RemoveFilteredLanguagesFromUsers: migrating =================
mastodon-init-db-start[24390]:    (0.2ms)  SHOW lock_timeout
mastodon-init-db-start[24390]: [strong_migrations] DANGER: No lock timeout set
mastodon-init-db-start[24390]: -- remove_column(:users, :filtered_languages, :string, {:array=>true, :default=>[], :null=>false})
mastodon-init-db-start[24390]:    (18.5ms)  ALTER TABLE "users" DROP COLUMN "filtered_languages"
mastodon-init-db-start[24390]:    -> 0.0187s
mastodon-init-db-start[24390]: == 20220527114923 RemoveFilteredLanguagesFromUsers: migrated (0.0198s) ========
mastodon-init-db-start[24390]: Chewy strategies stack: [2] -> bypass, now bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]:   TRANSACTION (0.2ms)  BEGIN
mastodon-init-db-start[24390]:   ActiveRecord::SchemaMigration Create (0.8ms)  INSERT INTO "schema_migrations" ("version") VALUES ($1) RETURNING "version"  [["version", "20220527114923"]]
mastodon-init-db-start[24390]:   TRANSACTION (8.8ms)  COMMIT
mastodon-init-db-start[24390]: Migrating to CreateWebhooks (20220606044941)
mastodon-init-db-start[24390]: Chewy strategies stack: [2] <- bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]: == 20220606044941 CreateWebhooks: migrating ===================================
mastodon-init-db-start[24390]:   TRANSACTION (0.2ms)  BEGIN
mastodon-init-db-start[24390]:    (0.2ms)  SHOW lock_timeout
mastodon-init-db-start[24390]: [strong_migrations] DANGER: No lock timeout set
mastodon-init-db-start[24390]: -- create_table(:webhooks)
mastodon-init-db-start[24390]:    (20.9ms)  CREATE TABLE "webhooks" ("id" bigserial primary key, "url" character varying NOT NULL, "events" character varying[] DEFAULT '{}' NOT NULL, "secret" character varying DEFAULT '' NOT NULL, "enabled" boolean DEFAULT TRUE NOT NULL, "created_at" timestamp(6) NOT NULL, "updated_at" timestamp(6) NOT NULL)
mastodon-init-db-start[24390]:    (1.7ms)  CREATE UNIQUE INDEX "index_webhooks_on_url" ON "webhooks" ("url")
mastodon-init-db-start[24390]:    -> 0.0251s
mastodon-init-db-start[24390]: == 20220606044941 CreateWebhooks: migrated (0.0259s) ==========================
mastodon-init-db-start[24390]: Chewy strategies stack: [2] -> bypass, now bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]:   ActiveRecord::SchemaMigration Create (0.3ms)  INSERT INTO "schema_migrations" ("version") VALUES ($1) RETURNING "version"  [["version", "20220606044941"]]
mastodon-init-db-start[24390]:   TRANSACTION (14.5ms)  COMMIT
mastodon-init-db-start[24390]: Migrating to CreateUserRoles (20220611210335)
mastodon-init-db-start[24390]: Chewy strategies stack: [2] <- bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]: == 20220611210335 CreateUserRoles: migrating ==================================
mastodon-init-db-start[24390]:   TRANSACTION (0.2ms)  BEGIN
mastodon-init-db-start[24390]:    (0.2ms)  SHOW lock_timeout
mastodon-init-db-start[24390]: [strong_migrations] DANGER: No lock timeout set
mastodon-init-db-start[24390]: -- create_table(:user_roles)
mastodon-init-db-start[24390]:    (8.4ms)  CREATE TABLE "user_roles" ("id" bigserial primary key, "name" character varying DEFAULT '' NOT NULL, "color" character varying DEFAULT '' NOT NULL, "position" integer DEFAULT 0 NOT NULL, "permissions" bigint DEFAULT 0 NOT NULL, "highlighted" boolean DEFAULT FALSE NOT NULL, "created_at" timestamp(6) NOT NULL, "updated_at" timestamp(6) NOT NULL)
mastodon-init-db-start[24390]:    -> 0.0102s
mastodon-init-db-start[24390]: == 20220611210335 CreateUserRoles: migrated (0.0111s) =========================
mastodon-init-db-start[24390]: Chewy strategies stack: [2] -> bypass, now bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]:   ActiveRecord::SchemaMigration Create (0.3ms)  INSERT INTO "schema_migrations" ("version") VALUES ($1) RETURNING "version"  [["version", "20220611210335"]]
mastodon-init-db-start[24390]:   TRANSACTION (7.3ms)  COMMIT
mastodon-init-db-start[24390]: Migrating to AddRoleIdToUsers (20220611212541)
mastodon-init-db-start[24390]: Chewy strategies stack: [2] <- bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]: == 20220611212541 AddRoleIdToUsers: migrating =================================
mastodon-init-db-start[24390]:    (0.2ms)  SHOW lock_timeout
mastodon-init-db-start[24390]: [strong_migrations] DANGER: No lock timeout set
mastodon-init-db-start[24390]: -- add_reference(:users, :role, {:foreign_key=>{:to_table=>"user_roles", :on_delete=>:nullify}, :index=>false})
mastodon-init-db-start[24390]:    (1.6ms)  ALTER TABLE "users" ADD "role_id" bigint
mastodon-init-db-start[24390]:    (10.3ms)  ALTER TABLE "users" ADD CONSTRAINT "fk_rails_642f17018b"
mastodon-init-db-start[24390]: FOREIGN KEY ("role_id")
mastodon-init-db-start[24390]:   REFERENCES "user_roles" ("id")
mastodon-init-db-start[24390]:  ON DELETE SET NULL
mastodon-init-db-start[24390]:    -> 0.0125s
mastodon-init-db-start[24390]: -- add_index(:users, :role_id, {:algorithm=>:concurrently, :where=>"role_id IS NOT NULL"})
mastodon-init-db-start[24390]:    (11.3ms)  CREATE INDEX CONCURRENTLY "index_users_on_role_id" ON "users" ("role_id") WHERE role_id IS NOT NULL
mastodon-init-db-start[24390]:    -> 0.0115s
mastodon-init-db-start[24390]: == 20220611212541 AddRoleIdToUsers: migrated (0.0246s) ========================
mastodon-init-db-start[24390]: Chewy strategies stack: [2] -> bypass, now bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]:   TRANSACTION (0.1ms)  BEGIN
mastodon-init-db-start[24390]:   ActiveRecord::SchemaMigration Create (0.9ms)  INSERT INTO "schema_migrations" ("version") VALUES ($1) RETURNING "version"  [["version", "20220611212541"]]
mastodon-init-db-start[24390]:   TRANSACTION (0.8ms)  COMMIT
mastodon-init-db-start[24390]: Migrating to CreateCustomFilterKeywords (20220613110628)
mastodon-init-db-start[24390]: Chewy strategies stack: [2] <- bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]: == 20220613110628 CreateCustomFilterKeywords: migrating =======================
mastodon-init-db-start[24390]:   TRANSACTION (0.1ms)  BEGIN
mastodon-init-db-start[24390]:    (0.1ms)  SHOW lock_timeout
mastodon-init-db-start[24390]: [strong_migrations] DANGER: No lock timeout set
mastodon-init-db-start[24390]: -- create_table(:custom_filter_keywords)
mastodon-init-db-start[24390]:    (8.8ms)  CREATE TABLE "custom_filter_keywords" ("id" bigserial primary key, "custom_filter_id" bigint NOT NULL, "keyword" text DEFAULT '' NOT NULL, "whole_word" boolean DEFAULT TRUE NOT NULL, "created_at" timestamp(6) NOT NULL, "updated_at" timestamp(6) NOT NULL, CONSTRAINT "fk_rails_5a49a74012"
mastodon-init-db-start[24390]: FOREIGN KEY ("custom_filter_id")
mastodon-init-db-start[24390]:   REFERENCES "custom_filters" ("id")
mastodon-init-db-start[24390]:  ON DELETE CASCADE)
mastodon-init-db-start[24390]:    (1.8ms)  CREATE INDEX "index_custom_filter_keywords_on_custom_filter_id" ON "custom_filter_keywords" ("custom_filter_id")
mastodon-init-db-start[24390]:    -> 0.0119s
mastodon-init-db-start[24390]: == 20220613110628 CreateCustomFilterKeywords: migrated (0.0126s) ==============
mastodon-init-db-start[24390]: Chewy strategies stack: [2] -> bypass, now bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]:   ActiveRecord::SchemaMigration Create (0.2ms)  INSERT INTO "schema_migrations" ("version") VALUES ($1) RETURNING "version"  [["version", "20220613110628"]]
mastodon-init-db-start[24390]:   TRANSACTION (2.0ms)  COMMIT
mastodon-init-db-start[24390]: Migrating to MigrateCustomFilters (20220613110711)
mastodon-init-db-start[24390]: Chewy strategies stack: [2] <- bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]: == 20220613110711 MigrateCustomFilters: migrating =============================
mastodon-init-db-start[24390]:   TRANSACTION (0.2ms)  BEGIN
mastodon-init-db-start[24390]:    (0.1ms)  SHOW lock_timeout
mastodon-init-db-start[24390]: [strong_migrations] DANGER: No lock timeout set
mastodon-init-db-start[24390]: -- execute("INSERT INTO custom_filter_keywords (id, custom_filter_id, keyword, whole_word, created_at, updated_at) SELECT id, id, phrase, whole_word, created_at, updated_at FROM custom_filters")
mastodon-init-db-start[24390]:    (0.8ms)  INSERT INTO custom_filter_keywords (id, custom_filter_id, keyword, whole_word, created_at, updated_at) SELECT id, id, phrase, whole_word, created_at, updated_at FROM custom_filters
mastodon-init-db-start[24390]:    -> 0.0009s
mastodon-init-db-start[24390]: == 20220613110711 MigrateCustomFilters: migrated (0.0017s) ====================
mastodon-init-db-start[24390]: Chewy strategies stack: [2] -> bypass, now bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]:   ActiveRecord::SchemaMigration Create (0.2ms)  INSERT INTO "schema_migrations" ("version") VALUES ($1) RETURNING "version"  [["version", "20220613110711"]]
mastodon-init-db-start[24390]:   TRANSACTION (0.9ms)  COMMIT
mastodon-init-db-start[24390]: Migrating to RemoveWholeWordFromCustomFilters (20220613110802)
mastodon-init-db-start[24390]: Chewy strategies stack: [2] <- bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]: == 20220613110802 RemoveWholeWordFromCustomFilters: migrating =================
mastodon-init-db-start[24390]:    (0.2ms)  SHOW lock_timeout
mastodon-init-db-start[24390]: [strong_migrations] DANGER: No lock timeout set
mastodon-init-db-start[24390]: -- remove_column(:custom_filters, :whole_word)
mastodon-init-db-start[24390]:    (1.8ms)  ALTER TABLE "custom_filters" DROP COLUMN "whole_word"
mastodon-init-db-start[24390]:    -> 0.0019s
mastodon-init-db-start[24390]: == 20220613110802 RemoveWholeWordFromCustomFilters: migrated (0.0025s) ========
mastodon-init-db-start[24390]: Chewy strategies stack: [2] -> bypass, now bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]:   TRANSACTION (0.2ms)  BEGIN
mastodon-init-db-start[24390]:   ActiveRecord::SchemaMigration Create (0.2ms)  INSERT INTO "schema_migrations" ("version") VALUES ($1) RETURNING "version"  [["version", "20220613110802"]]
mastodon-init-db-start[24390]:   TRANSACTION (2.8ms)  COMMIT
mastodon-init-db-start[24390]: Migrating to AddActionToCustomFilters (20220613110834)
mastodon-init-db-start[24390]: Chewy strategies stack: [2] <- bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]: == 20220613110834 AddActionToCustomFilters: migrating =========================
mastodon-init-db-start[24390]:    (0.2ms)  SHOW lock_timeout
mastodon-init-db-start[24390]: [strong_migrations] DANGER: No lock timeout set
mastodon-init-db-start[24390]: -- transaction_open?()
mastodon-init-db-start[24390]:    -> 0.0000s
mastodon-init-db-start[24390]: -- execute("SET statement_timeout TO 0")
mastodon-init-db-start[24390]:    (0.1ms)  SET statement_timeout TO 0
mastodon-init-db-start[24390]:    -> 0.0003s
mastodon-init-db-start[24390]: -- transaction()
mastodon-init-db-start[24390]: -- add_column(:custom_filters, :action, :integer, {:default=>nil})
mastodon-init-db-start[24390]:   TRANSACTION (0.1ms)  BEGIN
mastodon-init-db-start[24390]:    (0.4ms)  ALTER TABLE "custom_filters" ADD "action" integer DEFAULT NULL
mastodon-init-db-start[24390]:    -> 0.0011s
mastodon-init-db-start[24390]: -- change_column_default(:custom_filters, :action, 0)
mastodon-init-db-start[24390]:    (0.3ms)  ALTER TABLE "custom_filters" ALTER COLUMN "action" SET DEFAULT 0
mastodon-init-db-start[24390]:    -> 0.0026s
mastodon-init-db-start[24390]:   TRANSACTION (0.8ms)  COMMIT
mastodon-init-db-start[24390]:    -> 0.0048s
mastodon-init-db-start[24390]: -- transaction_open?()
mastodon-init-db-start[24390]:    -> 0.0000s
mastodon-init-db-start[24390]: -- exec_query("SELECT reltuples FROM pg_class WHERE relname = 'custom_filters'")
mastodon-init-db-start[24390]:   SQL (0.4ms)  SELECT reltuples FROM pg_class WHERE relname = 'custom_filters'
mastodon-init-db-start[24390]:    -> 0.0006s
mastodon-init-db-start[24390]: -- exec_query("SELECT COUNT(*) AS count FROM \"custom_filters\"")
mastodon-init-db-start[24390]:   SQL (0.4ms)  SELECT COUNT(*) AS count FROM "custom_filters"
mastodon-init-db-start[24390]:    -> 0.0006s
mastodon-init-db-start[24390]: -- change_column_null(:custom_filters, :action, false)
mastodon-init-db-start[24390]:    (1.1ms)  ALTER TABLE "custom_filters" ALTER COLUMN "action" SET NOT NULL
mastodon-init-db-start[24390]:    -> 0.0012s
mastodon-init-db-start[24390]: -- execute("UPDATE custom_filters SET action = 1 WHERE irreversible IS TRUE")
mastodon-init-db-start[24390]:    (0.4ms)  UPDATE custom_filters SET action = 1 WHERE irreversible IS TRUE
mastodon-init-db-start[24390]:    -> 0.0006s
mastodon-init-db-start[24390]: == 20220613110834 AddActionToCustomFilters: migrated (0.0095s) ================
mastodon-init-db-start[24390]: Chewy strategies stack: [2] -> bypass, now bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]:   TRANSACTION (0.1ms)  BEGIN
mastodon-init-db-start[24390]:   ActiveRecord::SchemaMigration Create (0.2ms)  INSERT INTO "schema_migrations" ("version") VALUES ($1) RETURNING "version"  [["version", "20220613110834"]]
mastodon-init-db-start[24390]:   TRANSACTION (0.8ms)  COMMIT
mastodon-init-db-start[24390]: Migrating to RemoveIrreversibleFromCustomFilters (20220613110903)
mastodon-init-db-start[24390]: Chewy strategies stack: [2] <- bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]: == 20220613110903 RemoveIrreversibleFromCustomFilters: migrating ==============
mastodon-init-db-start[24390]:    (0.2ms)  SHOW lock_timeout
mastodon-init-db-start[24390]: [strong_migrations] DANGER: No lock timeout set
mastodon-init-db-start[24390]: -- remove_column(:custom_filters, :irreversible)
mastodon-init-db-start[24390]:    (1.2ms)  ALTER TABLE "custom_filters" DROP COLUMN "irreversible"
mastodon-init-db-start[24390]:    -> 0.0013s
mastodon-init-db-start[24390]: == 20220613110903 RemoveIrreversibleFromCustomFilters: migrated (0.0018s) =====
mastodon-init-db-start[24390]: Chewy strategies stack: [2] -> bypass, now bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]:   TRANSACTION (0.1ms)  BEGIN
mastodon-init-db-start[24390]:   ActiveRecord::SchemaMigration Create (0.2ms)  INSERT INTO "schema_migrations" ("version") VALUES ($1) RETURNING "version"  [["version", "20220613110903"]]
mastodon-init-db-start[24390]:   TRANSACTION (0.7ms)  COMMIT
mastodon-init-db-start[24390]: Migrating to MigrateRoles (20220617202502)
mastodon-init-db-start[24390]: Chewy strategies stack: [2] <- bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]: == 20220617202502 MigrateRoles: migrating =====================================
mastodon-init-db-start[24390]:   UserRole Load (0.3ms)  SELECT "user_roles".* FROM "user_roles" WHERE "user_roles"."id" = $1 LIMIT $2  [["id", -99], ["LIMIT", 1]]
mastodon-init-db-start[24390]:   TRANSACTION (0.1ms)  BEGIN
mastodon-init-db-start[24390]:   UserRole Create (1.9ms)  INSERT INTO "user_roles" ("id", "position", "permissions", "created_at", "updated_at") VALUES ($1, $2, $3, $4, $5) RETURNING "id"  [["id", -99], ["position", -1], ["permissions", 65536], ["created_at", "2022-10-26 12:16:26.663741"], ["updated_at", "2022-10-26 12:16:26.663741"]]
mastodon-init-db-start[24390]:   TRANSACTION (0.8ms)  COMMIT
mastodon-init-db-start[24390]:   UserRole Load (0.3ms)  SELECT "user_roles".* FROM "user_roles" WHERE "user_roles"."name" = $1 LIMIT $2  [["name", "Moderator"], ["LIMIT", 1]]
mastodon-init-db-start[24390]:   TRANSACTION (0.2ms)  BEGIN
mastodon-init-db-start[24390]:   UserRole Create (0.3ms)  INSERT INTO "user_roles" ("name", "position", "permissions", "highlighted", "created_at", "updated_at") VALUES ($1, $2, $3, $4, $5, $6) RETURNING "id"  [["name", "Moderator"], ["position", 10], ["permissions", 1308], ["highlighted", true], ["created_at", "2022-10-26 12:16:26.670780"], ["updated_at", "2022-10-26 12:16:26.670780"]]
mastodon-init-db-start[24390]:   TRANSACTION (0.9ms)  COMMIT
mastodon-init-db-start[24390]:   UserRole Load (0.2ms)  SELECT "user_roles".* FROM "user_roles" WHERE "user_roles"."name" = $1 LIMIT $2  [["name", "Admin"], ["LIMIT", 1]]
mastodon-init-db-start[24390]:   TRANSACTION (0.1ms)  BEGIN
mastodon-init-db-start[24390]:   UserRole Create (0.3ms)  INSERT INTO "user_roles" ("name", "position", "permissions", "highlighted", "created_at", "updated_at") VALUES ($1, $2, $3, $4, $5, $6) RETURNING "id"  [["name", "Admin"], ["position", 100], ["permissions", 983036], ["highlighted", true], ["created_at", "2022-10-26 12:16:26.674545"], ["updated_at", "2022-10-26 12:16:26.674545"]]
mastodon-init-db-start[24390]:   TRANSACTION (0.8ms)  COMMIT
mastodon-init-db-start[24390]:   UserRole Load (0.2ms)  SELECT "user_roles".* FROM "user_roles" WHERE "user_roles"."name" = $1 LIMIT $2  [["name", "Owner"], ["LIMIT", 1]]
mastodon-init-db-start[24390]:   TRANSACTION (0.1ms)  BEGIN
mastodon-init-db-start[24390]:   UserRole Create (0.3ms)  INSERT INTO "user_roles" ("name", "position", "permissions", "highlighted", "created_at", "updated_at") VALUES ($1, $2, $3, $4, $5, $6) RETURNING "id"  [["name", "Owner"], ["position", 1000], ["permissions", 1], ["highlighted", true], ["created_at", "2022-10-26 12:16:26.678245"], ["updated_at", "2022-10-26 12:16:26.678245"]]
mastodon-init-db-start[24390]:   TRANSACTION (0.7ms)  COMMIT
mastodon-init-db-start[24390]:   MigrateRoles::UserRole Load (0.4ms)  SELECT "user_roles".* FROM "user_roles" WHERE "user_roles"."name" = $1 LIMIT $2  [["name", "Admin"], ["LIMIT", 1]]
mastodon-init-db-start[24390]:   MigrateRoles::UserRole Load (0.2ms)  SELECT "user_roles".* FROM "user_roles" WHERE "user_roles"."name" = $1 LIMIT $2  [["name", "Moderator"], ["LIMIT", 1]]
mastodon-init-db-start[24390]:    (0.4ms)  SELECT "users"."id" FROM "users" WHERE "users"."admin" = $1 ORDER BY "users"."id" ASC LIMIT $2  [["admin", true], ["LIMIT", 1000]]
mastodon-init-db-start[24390]:   MigrateRoles::User Update All (2.3ms)  UPDATE "users" SET "role_id" = $1 WHERE "users"."admin" = $2 AND "users"."id" = $3  [["role_id", 2], ["admin", true], ["id", 1]]
mastodon-init-db-start[24390]:    (0.3ms)  SELECT "users"."id" FROM "users" WHERE "users"."moderator" = $1 ORDER BY "users"."id" ASC LIMIT $2  [["moderator", true], ["LIMIT", 1000]]
mastodon-init-db-start[24390]: == 20220617202502 MigrateRoles: migrated (0.1813s) ============================
mastodon-init-db-start[24390]: Chewy strategies stack: [2] -> bypass, now bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]:   TRANSACTION (0.1ms)  BEGIN
mastodon-init-db-start[24390]:   ActiveRecord::SchemaMigration Create (0.2ms)  INSERT INTO "schema_migrations" ("version") VALUES ($1) RETURNING "version"  [["version", "20220617202502"]]
mastodon-init-db-start[24390]:   TRANSACTION (0.8ms)  COMMIT
mastodon-init-db-start[24390]: Migrating to MigrateSettingsToUserRoles (20220704024901)
mastodon-init-db-start[24390]: Chewy strategies stack: [2] <- bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]: == 20220704024901 MigrateSettingsToUserRoles: migrating =======================
mastodon-init-db-start[24390]:   MigrateSettingsToUserRoles::UserRole Load (0.2ms)  SELECT "user_roles".* FROM "user_roles" WHERE "user_roles"."name" = $1 LIMIT $2  [["name", "Owner"], ["LIMIT", 1]]
mastodon-init-db-start[24390]:   MigrateSettingsToUserRoles::UserRole Load (0.2ms)  SELECT "user_roles".* FROM "user_roles" WHERE "user_roles"."name" = $1 LIMIT $2  [["name", "Admin"], ["LIMIT", 1]]
mastodon-init-db-start[24390]:   MigrateSettingsToUserRoles::UserRole Load (0.2ms)  SELECT "user_roles".* FROM "user_roles" WHERE "user_roles"."name" = $1 LIMIT $2  [["name", "Moderator"], ["LIMIT", 1]]
mastodon-init-db-start[24390]:   MigrateSettingsToUserRoles::UserRole Load (0.3ms)  SELECT "user_roles".* FROM "user_roles" WHERE "user_roles"."id" = $1 LIMIT $2  [["id", -99], ["LIMIT", 1]]
mastodon-init-db-start[24390]:   Setting Load (0.7ms)  SELECT "settings".* FROM "settings" WHERE (thing_type is NULL and thing_id is NULL) AND "settings"."var" = $1 ORDER BY "settings"."id" ASC LIMIT $2  [["var", "min_invite_role"], ["LIMIT", 1]]
mastodon-init-db-start[24390]:   Setting Load (0.5ms)  SELECT "settings".* FROM "settings" WHERE (thing_type is NULL and thing_id is NULL) AND "settings"."var" = $1 ORDER BY "settings"."id" ASC LIMIT $2  [["var", "show_staff_badge"], ["LIMIT", 1]]
mastodon-init-db-start[24390]:   TRANSACTION (0.2ms)  BEGIN
mastodon-init-db-start[24390]:   MigrateSettingsToUserRoles::UserRole Update (0.3ms)  UPDATE "user_roles" SET "permissions" = $1, "updated_at" = $2 WHERE "user_roles"."id" = $3  [["permissions", 0], ["updated_at", "2022-10-26 12:16:26.853177"], ["id", -99]]
mastodon-init-db-start[24390]:   TRANSACTION (0.7ms)  COMMIT
mastodon-init-db-start[24390]:   TRANSACTION (0.1ms)  BEGIN
mastodon-init-db-start[24390]:   MigrateSettingsToUserRoles::UserRole Update (0.3ms)  UPDATE "user_roles" SET "permissions" = $1, "updated_at" = $2 WHERE "user_roles"."id" = $3  [["permissions", 1048572], ["updated_at", "2022-10-26 12:16:26.855990"], ["id", 2]]
mastodon-init-db-start[24390]:   TRANSACTION (0.6ms)  COMMIT
mastodon-init-db-start[24390]: == 20220704024901 MigrateSettingsToUserRoles: migrated (0.0923s) ==============
mastodon-init-db-start[24390]: Chewy strategies stack: [2] -> bypass, now bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]:   TRANSACTION (0.2ms)  BEGIN
mastodon-init-db-start[24390]:   ActiveRecord::SchemaMigration Create (0.3ms)  INSERT INTO "schema_migrations" ("version") VALUES ($1) RETURNING "version"  [["version", "20220704024901"]]
mastodon-init-db-start[24390]:   TRANSACTION (0.8ms)  COMMIT
mastodon-init-db-start[24390]: Migrating to AddDisplayNameToTags (20220710102457)
mastodon-init-db-start[24390]: Chewy strategies stack: [2] <- bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]: == 20220710102457 AddDisplayNameToTags: migrating =============================
mastodon-init-db-start[24390]:   TRANSACTION (0.1ms)  BEGIN
mastodon-init-db-start[24390]:    (0.2ms)  SHOW lock_timeout
mastodon-init-db-start[24390]: [strong_migrations] DANGER: No lock timeout set
mastodon-init-db-start[24390]: -- add_column(:tags, :display_name, :string)
mastodon-init-db-start[24390]:    (0.7ms)  ALTER TABLE "tags" ADD "display_name" character varying
mastodon-init-db-start[24390]:    -> 0.0012s
mastodon-init-db-start[24390]: == 20220710102457 AddDisplayNameToTags: migrated (0.0020s) ====================
mastodon-init-db-start[24390]: Chewy strategies stack: [2] -> bypass, now bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]:   ActiveRecord::SchemaMigration Create (0.2ms)  INSERT INTO "schema_migrations" ("version") VALUES ($1) RETURNING "version"  [["version", "20220710102457"]]
mastodon-init-db-start[24390]:   TRANSACTION (1.3ms)  COMMIT
mastodon-init-db-start[24390]: Migrating to CreateTagFollows (20220714171049)
mastodon-init-db-start[24390]: Chewy strategies stack: [2] <- bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]: == 20220714171049 CreateTagFollows: migrating =================================
mastodon-init-db-start[24390]:   TRANSACTION (0.2ms)  BEGIN
mastodon-init-db-start[24390]:    (0.1ms)  SHOW lock_timeout
mastodon-init-db-start[24390]: [strong_migrations] DANGER: No lock timeout set
mastodon-init-db-start[24390]: -- create_table(:tag_follows)
mastodon-init-db-start[24390]:    (7.2ms)  CREATE TABLE "tag_follows" ("id" bigserial primary key, "tag_id" bigint NOT NULL, "account_id" bigint NOT NULL, "created_at" timestamp(6) NOT NULL, "updated_at" timestamp(6) NOT NULL, CONSTRAINT "fk_rails_0deefe597f"
mastodon-init-db-start[24390]: FOREIGN KEY ("tag_id")
mastodon-init-db-start[24390]:   REFERENCES "tags" ("id")
mastodon-init-db-start[24390]:  ON DELETE CASCADE, CONSTRAINT "fk_rails_091e831473"
mastodon-init-db-start[24390]: FOREIGN KEY ("account_id")
mastodon-init-db-start[24390]:   REFERENCES "accounts" ("id")
mastodon-init-db-start[24390]:  ON DELETE CASCADE)
mastodon-init-db-start[24390]:    (1.8ms)  CREATE INDEX "index_tag_follows_on_tag_id" ON "tag_follows" ("tag_id")
mastodon-init-db-start[24390]:    -> 0.0097s
mastodon-init-db-start[24390]: -- add_index(:tag_follows, [:account_id, :tag_id], {:unique=>true})
mastodon-init-db-start[24390]:    (1.7ms)  CREATE UNIQUE INDEX "index_tag_follows_on_account_id_and_tag_id" ON "tag_follows" ("account_id", "tag_id")
mastodon-init-db-start[24390]:    -> 0.0019s
mastodon-init-db-start[24390]: == 20220714171049 CreateTagFollows: migrated (0.0125s) ========================
mastodon-init-db-start[24390]: Chewy strategies stack: [2] -> bypass, now bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]:   ActiveRecord::SchemaMigration Create (0.2ms)  INSERT INTO "schema_migrations" ("version") VALUES ($1) RETURNING "version"  [["version", "20220714171049"]]
mastodon-init-db-start[24390]:   TRANSACTION (5.1ms)  COMMIT
mastodon-init-db-start[24390]: Migrating to FixCustomFilterKeywordsIdSeq (20220729171123)
mastodon-init-db-start[24390]: Chewy strategies stack: [2] <- bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]: == 20220729171123 FixCustomFilterKeywordsIdSeq: migrating =====================
mastodon-init-db-start[24390]:    (0.2ms)  SHOW lock_timeout
mastodon-init-db-start[24390]: [strong_migrations] DANGER: No lock timeout set
mastodon-init-db-start[24390]: -- execute("BEGIN; LOCK TABLE custom_filter_keywords IN EXCLUSIVE MODE; SELECT setval('custom_filter_keywords_id_seq'::regclass, id) FROM custom_filter_keywords ORDER BY id DESC LIMIT 1; COMMIT;")
mastodon-init-db-start[24390]:    (0.7ms)  BEGIN; LOCK TABLE custom_filter_keywords IN EXCLUSIVE MODE; SELECT setval('custom_filter_keywords_id_seq'::regclass, id) FROM custom_filter_keywords ORDER BY id DESC LIMIT 1; COMMIT;
mastodon-init-db-start[24390]:    -> 0.0009s
mastodon-init-db-start[24390]: == 20220729171123 FixCustomFilterKeywordsIdSeq: migrated (0.0014s) ============
mastodon-init-db-start[24390]: Chewy strategies stack: [2] -> bypass, now bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]:   TRANSACTION (0.1ms)  BEGIN
mastodon-init-db-start[24390]:   ActiveRecord::SchemaMigration Create (0.2ms)  INSERT INTO "schema_migrations" ("version") VALUES ($1) RETURNING "version"  [["version", "20220729171123"]]
mastodon-init-db-start[24390]:   TRANSACTION (0.9ms)  COMMIT
mastodon-init-db-start[24390]: Migrating to CreateCustomFilterStatuses (20220808101323)
mastodon-init-db-start[24390]: Chewy strategies stack: [2] <- bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]: == 20220808101323 CreateCustomFilterStatuses: migrating =======================
mastodon-init-db-start[24390]:   TRANSACTION (0.1ms)  BEGIN
mastodon-init-db-start[24390]:    (0.1ms)  SHOW lock_timeout
mastodon-init-db-start[24390]: [strong_migrations] DANGER: No lock timeout set
mastodon-init-db-start[24390]: -- create_table(:custom_filter_statuses)
mastodon-init-db-start[24390]:    (6.5ms)  CREATE TABLE "custom_filter_statuses" ("id" bigserial primary key, "custom_filter_id" bigint NOT NULL, "status_id" bigint NOT NULL, "created_at" timestamp(6) NOT NULL, "updated_at" timestamp(6) NOT NULL, CONSTRAINT "fk_rails_e2ddaf5b14"
mastodon-init-db-start[24390]: FOREIGN KEY ("custom_filter_id")
mastodon-init-db-start[24390]:   REFERENCES "custom_filters" ("id")
mastodon-init-db-start[24390]:  ON DELETE CASCADE, CONSTRAINT "fk_rails_2f6d20c0cf"
mastodon-init-db-start[24390]: FOREIGN KEY ("status_id")
mastodon-init-db-start[24390]:   REFERENCES "statuses" ("id")
mastodon-init-db-start[24390]:  ON DELETE CASCADE)
mastodon-init-db-start[24390]:    (1.8ms)  CREATE INDEX "index_custom_filter_statuses_on_custom_filter_id" ON "custom_filter_statuses" ("custom_filter_id")
mastodon-init-db-start[24390]:    (2.2ms)  CREATE INDEX "index_custom_filter_statuses_on_status_id" ON "custom_filter_statuses" ("status_id")
mastodon-init-db-start[24390]:    -> 0.0113s
mastodon-init-db-start[24390]: == 20220808101323 CreateCustomFilterStatuses: migrated (0.0120s) ==============
mastodon-init-db-start[24390]: Chewy strategies stack: [2] -> bypass, now bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]:   ActiveRecord::SchemaMigration Create (0.2ms)  INSERT INTO "schema_migrations" ("version") VALUES ($1) RETURNING "version"  [["version", "20220808101323"]]
mastodon-init-db-start[24390]:   TRANSACTION (1.4ms)  COMMIT
mastodon-init-db-start[24390]: Migrating to AddHumanIdentifierToAdminActionLogs (20220824164433)
mastodon-init-db-start[24390]: Chewy strategies stack: [2] <- bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]: == 20220824164433 AddHumanIdentifierToAdminActionLogs: migrating ==============
mastodon-init-db-start[24390]:   TRANSACTION (0.2ms)  BEGIN
mastodon-init-db-start[24390]:    (0.1ms)  SHOW lock_timeout
mastodon-init-db-start[24390]: [strong_migrations] DANGER: No lock timeout set
mastodon-init-db-start[24390]: -- add_column(:admin_action_logs, :human_identifier, :string)
mastodon-init-db-start[24390]:    (0.3ms)  ALTER TABLE "admin_action_logs" ADD "human_identifier" character varying
mastodon-init-db-start[24390]:    -> 0.0006s
mastodon-init-db-start[24390]: -- add_column(:admin_action_logs, :route_param, :string)
mastodon-init-db-start[24390]:    (0.2ms)  ALTER TABLE "admin_action_logs" ADD "route_param" character varying
mastodon-init-db-start[24390]:    -> 0.0005s
mastodon-init-db-start[24390]: -- add_column(:admin_action_logs, :permalink, :string)
mastodon-init-db-start[24390]:    (0.2ms)  ALTER TABLE "admin_action_logs" ADD "permalink" character varying
mastodon-init-db-start[24390]:    -> 0.0004s
mastodon-init-db-start[24390]: == 20220824164433 AddHumanIdentifierToAdminActionLogs: migrated (0.0023s) =====
mastodon-init-db-start[24390]: Chewy strategies stack: [2] -> bypass, now bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]:   ActiveRecord::SchemaMigration Create (0.4ms)  INSERT INTO "schema_migrations" ("version") VALUES ($1) RETURNING "version"  [["version", "20220824164433"]]
mastodon-init-db-start[24390]:   TRANSACTION (1.3ms)  COMMIT
mastodon-init-db-start[24390]: Migrating to RemoveRecordedChangesFromAdminActionLogs (20220824164532)
mastodon-init-db-start[24390]: Chewy strategies stack: [2] <- bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]: == 20220824164532 RemoveRecordedChangesFromAdminActionLogs: migrating =========
mastodon-init-db-start[24390]:    (0.2ms)  SHOW lock_timeout
mastodon-init-db-start[24390]: [strong_migrations] DANGER: No lock timeout set
mastodon-init-db-start[24390]: -- remove_column(:admin_action_logs, :recorded_changes, :text)
mastodon-init-db-start[24390]:    (1.2ms)  ALTER TABLE "admin_action_logs" DROP COLUMN "recorded_changes"
mastodon-init-db-start[24390]:    -> 0.0014s
mastodon-init-db-start[24390]: == 20220824164532 RemoveRecordedChangesFromAdminActionLogs: migrated (0.0021s)
mastodon-init-db-start[24390]: Chewy strategies stack: [2] -> bypass, now bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]:   TRANSACTION (0.1ms)  BEGIN
mastodon-init-db-start[24390]:   ActiveRecord::SchemaMigration Create (0.2ms)  INSERT INTO "schema_migrations" ("version") VALUES ($1) RETURNING "version"  [["version", "20220824164532"]]
mastodon-init-db-start[24390]:   TRANSACTION (0.8ms)  COMMIT
mastodon-init-db-start[24390]: Migrating to CreateStatusTrends (20220824233535)
mastodon-init-db-start[24390]: Chewy strategies stack: [2] <- bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]: == 20220824233535 CreateStatusTrends: migrating ===============================
mastodon-init-db-start[24390]:   TRANSACTION (0.1ms)  BEGIN
mastodon-init-db-start[24390]:    (0.1ms)  SHOW lock_timeout
mastodon-init-db-start[24390]: [strong_migrations] DANGER: No lock timeout set
mastodon-init-db-start[24390]: -- create_table(:status_trends)
mastodon-init-db-start[24390]:    (8.2ms)  CREATE TABLE "status_trends" ("id" bigserial primary key, "status_id" bigint NOT NULL, "account_id" bigint NOT NULL, "score" float DEFAULT 0.0 NOT NULL, "rank" integer DEFAULT 0 NOT NULL, "allowed" boolean DEFAULT FALSE NOT NULL, "language" character varying, CONSTRAINT "fk_rails_68c610dc1a"
mastodon-init-db-start[24390]: FOREIGN KEY ("status_id")
mastodon-init-db-start[24390]:   REFERENCES "statuses" ("id")
mastodon-init-db-start[24390]:  ON DELETE CASCADE, CONSTRAINT "fk_rails_a6b527ea49"
mastodon-init-db-start[24390]: FOREIGN KEY ("account_id")
mastodon-init-db-start[24390]:   REFERENCES "accounts" ("id")
mastodon-init-db-start[24390]:  ON DELETE CASCADE)
mastodon-init-db-start[24390]:    (1.7ms)  CREATE UNIQUE INDEX "index_status_trends_on_status_id" ON "status_trends" ("status_id")
mastodon-init-db-start[24390]:    (2.0ms)  CREATE INDEX "index_status_trends_on_account_id" ON "status_trends" ("account_id")
mastodon-init-db-start[24390]:    -> 0.0136s
mastodon-init-db-start[24390]: == 20220824233535 CreateStatusTrends: migrated (0.0144s) ======================
mastodon-init-db-start[24390]: Chewy strategies stack: [2] -> bypass, now bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]:   ActiveRecord::SchemaMigration Create (0.2ms)  INSERT INTO "schema_migrations" ("version") VALUES ($1) RETURNING "version"  [["version", "20220824233535"]]
mastodon-init-db-start[24390]:   TRANSACTION (6.0ms)  COMMIT
mastodon-init-db-start[24390]: Migrating to ChangeCanonicalEmailBlocksNullable (20220827195229)
mastodon-init-db-start[24390]: Chewy strategies stack: [2] <- bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]: == 20220827195229 ChangeCanonicalEmailBlocksNullable: migrating ===============
mastodon-init-db-start[24390]:   TRANSACTION (0.2ms)  BEGIN
mastodon-init-db-start[24390]:    (0.1ms)  SHOW lock_timeout
mastodon-init-db-start[24390]: [strong_migrations] DANGER: No lock timeout set
mastodon-init-db-start[24390]: -- change_column(:canonical_email_blocks, :reference_account_id, :bigint, {:null=>true, :default=>nil})
mastodon-init-db-start[24390]:    (2.8ms)  ALTER TABLE "canonical_email_blocks" ALTER COLUMN "reference_account_id" TYPE bigint, ALTER COLUMN "reference_account_id" DROP DEFAULT, ALTER COLUMN "reference_account_id" DROP NOT NULL
mastodon-init-db-start[24390]:    -> 0.0031s
mastodon-init-db-start[24390]: == 20220827195229 ChangeCanonicalEmailBlocksNullable: migrated (0.0039s) ======
mastodon-init-db-start[24390]: Chewy strategies stack: [2] -> bypass, now bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]:   ActiveRecord::SchemaMigration Create (0.2ms)  INSERT INTO "schema_migrations" ("version") VALUES ($1) RETURNING "version"  [["version", "20220827195229"]]
mastodon-init-db-start[24390]:   TRANSACTION (10.6ms)  COMMIT
mastodon-init-db-start[24390]: Migrating to AddLanguagesToFollows (20220829192633)
mastodon-init-db-start[24390]: Chewy strategies stack: [2] <- bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]: == 20220829192633 AddLanguagesToFollows: migrating ============================
mastodon-init-db-start[24390]:   TRANSACTION (0.1ms)  BEGIN
mastodon-init-db-start[24390]:    (0.2ms)  SHOW lock_timeout
mastodon-init-db-start[24390]: [strong_migrations] DANGER: No lock timeout set
mastodon-init-db-start[24390]: -- add_column(:follows, :languages, :string, {:array=>true})
mastodon-init-db-start[24390]:    (0.3ms)  ALTER TABLE "follows" ADD "languages" character varying[]
mastodon-init-db-start[24390]:    -> 0.0006s
mastodon-init-db-start[24390]: == 20220829192633 AddLanguagesToFollows: migrated (0.0013s) ===================
mastodon-init-db-start[24390]: Chewy strategies stack: [2] -> bypass, now bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]:   ActiveRecord::SchemaMigration Create (0.2ms)  INSERT INTO "schema_migrations" ("version") VALUES ($1) RETURNING "version"  [["version", "20220829192633"]]
mastodon-init-db-start[24390]:   TRANSACTION (1.2ms)  COMMIT
mastodon-init-db-start[24390]: Migrating to AddLanguagesToFollowRequests (20220829192658)
mastodon-init-db-start[24390]: Chewy strategies stack: [2] <- bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]: == 20220829192658 AddLanguagesToFollowRequests: migrating =====================
mastodon-init-db-start[24390]:   TRANSACTION (0.2ms)  BEGIN
mastodon-init-db-start[24390]:    (0.2ms)  SHOW lock_timeout
mastodon-init-db-start[24390]: [strong_migrations] DANGER: No lock timeout set
mastodon-init-db-start[24390]: -- add_column(:follow_requests, :languages, :string, {:array=>true})
mastodon-init-db-start[24390]:    (0.4ms)  ALTER TABLE "follow_requests" ADD "languages" character varying[]
mastodon-init-db-start[24390]:    -> 0.0006s
mastodon-init-db-start[24390]: == 20220829192658 AddLanguagesToFollowRequests: migrated (0.0015s) ============
mastodon-init-db-start[24390]: Chewy strategies stack: [2] -> bypass, now bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]:   ActiveRecord::SchemaMigration Create (0.2ms)  INSERT INTO "schema_migrations" ("version") VALUES ($1) RETURNING "version"  [["version", "20220829192658"]]
mastodon-init-db-start[24390]:   TRANSACTION (7.3ms)  COMMIT
mastodon-init-db-start[24390]: Migrating to CreatePreviewCardTrends (20221006061337)
mastodon-init-db-start[24390]: Chewy strategies stack: [2] <- bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]: == 20221006061337 CreatePreviewCardTrends: migrating ==========================
mastodon-init-db-start[24390]:   TRANSACTION (0.2ms)  BEGIN
mastodon-init-db-start[24390]:    (0.2ms)  SHOW lock_timeout
mastodon-init-db-start[24390]: [strong_migrations] DANGER: No lock timeout set
mastodon-init-db-start[24390]: -- create_table(:preview_card_trends)
mastodon-init-db-start[24390]:    (16.7ms)  CREATE TABLE "preview_card_trends" ("id" bigserial primary key, "preview_card_id" bigint NOT NULL, "score" float DEFAULT 0.0 NOT NULL, "rank" integer DEFAULT 0 NOT NULL, "allowed" boolean DEFAULT FALSE NOT NULL, "language" character varying, CONSTRAINT "fk_rails_371593db34"
mastodon-init-db-start[24390]: FOREIGN KEY ("preview_card_id")
mastodon-init-db-start[24390]:   REFERENCES "preview_cards" ("id")
mastodon-init-db-start[24390]:  ON DELETE CASCADE)
mastodon-init-db-start[24390]:    (1.6ms)  CREATE UNIQUE INDEX "index_preview_card_trends_on_preview_card_id" ON "preview_card_trends" ("preview_card_id")
mastodon-init-db-start[24390]:    -> 0.0197s
mastodon-init-db-start[24390]: == 20221006061337 CreatePreviewCardTrends: migrated (0.0204s) =================
mastodon-init-db-start[24390]: Chewy strategies stack: [2] -> bypass, now bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]:   ActiveRecord::SchemaMigration Create (0.3ms)  INSERT INTO "schema_migrations" ("version") VALUES ($1) RETURNING "version"  [["version", "20221006061337"]]
mastodon-init-db-start[24390]:   TRANSACTION (1.4ms)  COMMIT
mastodon-init-db-start[24390]: Migrating to AddBlurhashToSiteUploads (20221012181003)
mastodon-init-db-start[24390]: Chewy strategies stack: [2] <- bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]: == 20221012181003 AddBlurhashToSiteUploads: migrating =========================
mastodon-init-db-start[24390]:   TRANSACTION (0.2ms)  BEGIN
mastodon-init-db-start[24390]:    (0.1ms)  SHOW lock_timeout
mastodon-init-db-start[24390]: [strong_migrations] DANGER: No lock timeout set
mastodon-init-db-start[24390]: -- add_column(:site_uploads, :blurhash, :string)
mastodon-init-db-start[24390]:    (0.3ms)  ALTER TABLE "site_uploads" ADD "blurhash" character varying
mastodon-init-db-start[24390]:    -> 0.0006s
mastodon-init-db-start[24390]: == 20221012181003 AddBlurhashToSiteUploads: migrated (0.0013s) ================
mastodon-init-db-start[24390]: Chewy strategies stack: [2] -> bypass, now bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]:   ActiveRecord::SchemaMigration Create (0.2ms)  INSERT INTO "schema_migrations" ("version") VALUES ($1) RETURNING "version"  [["version", "20221012181003"]]
mastodon-init-db-start[24390]:   TRANSACTION (0.9ms)  COMMIT
mastodon-init-db-start[24390]: Migrating to AddIndexFeaturedTagsOnAccountIdAndTagId (20221021055441)
mastodon-init-db-start[24390]: Chewy strategies stack: [2] <- bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]: == 20221021055441 AddIndexFeaturedTagsOnAccountIdAndTagId: migrating ==========
mastodon-init-db-start[24390]:    (1.1ms)  SELECT string_agg(id::text, ',') AS ids FROM featured_tags GROUP BY account_id, tag_id HAVING count(*) > 1
mastodon-init-db-start[24390]:    (0.2ms)  SHOW lock_timeout
mastodon-init-db-start[24390]: [strong_migrations] DANGER: No lock timeout set
mastodon-init-db-start[24390]: -- add_index(:featured_tags, [:account_id, :tag_id], {:unique=>true, :algorithm=>:concurrently})
mastodon-init-db-start[24390]:    (4.5ms)  CREATE UNIQUE INDEX CONCURRENTLY "index_featured_tags_on_account_id_and_tag_id" ON "featured_tags" ("account_id", "tag_id")
mastodon-init-db-start[24390]:    -> 0.0047s
mastodon-init-db-start[24390]: -- remove_index(:featured_tags, [:account_id], {:algorithm=>:concurrently})
mastodon-init-db-start[24390]:    (4.0ms)  DROP INDEX CONCURRENTLY "index_featured_tags_on_account_id"
mastodon-init-db-start[24390]:    -> 0.0083s
mastodon-init-db-start[24390]: == 20221021055441 AddIndexFeaturedTagsOnAccountIdAndTagId: migrated (0.0167s) =
mastodon-init-db-start[24390]: Chewy strategies stack: [2] -> bypass, now bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]:   TRANSACTION (0.2ms)  BEGIN
mastodon-init-db-start[24390]:   ActiveRecord::SchemaMigration Create (0.2ms)  INSERT INTO "schema_migrations" ("version") VALUES ($1) RETURNING "version"  [["version", "20221021055441"]]
mastodon-init-db-start[24390]:   TRANSACTION (0.8ms)  COMMIT
mastodon-init-db-start[24390]: Migrating to AddIndexIpBlocksOnIp (20221025171544)
mastodon-init-db-start[24390]: Chewy strategies stack: [2] <- bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]: == 20221025171544 AddIndexIpBlocksOnIp: migrating =============================
mastodon-init-db-start[24390]:    (1.0ms)  SELECT string_agg(id::text, ',') AS ids FROM ip_blocks GROUP BY ip HAVING count(*) > 1
mastodon-init-db-start[24390]:    (0.2ms)  SHOW lock_timeout
mastodon-init-db-start[24390]: [strong_migrations] DANGER: No lock timeout set
mastodon-init-db-start[24390]: -- add_index(:ip_blocks, :ip, {:unique=>true, :algorithm=>:concurrently})
mastodon-init-db-start[24390]:    (4.0ms)  CREATE UNIQUE INDEX CONCURRENTLY "index_ip_blocks_on_ip" ON "ip_blocks" ("ip")
mastodon-init-db-start[24390]:    -> 0.0131s
mastodon-init-db-start[24390]: == 20221025171544 AddIndexIpBlocksOnIp: migrated (0.0243s) ====================
mastodon-init-db-start[24390]: Chewy strategies stack: [2] -> bypass, now bypass @ /nix/store/irmpxxkvplkvnvsy3mvjx7iqfkrlan74-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/chewy-7.2.4/lib/chewy/railtie.rb:28
mastodon-init-db-start[24390]:   TRANSACTION (0.1ms)  BEGIN
mastodon-init-db-start[24390]:   ActiveRecord::SchemaMigration Create (0.2ms)  INSERT INTO "schema_migrations" ("version") VALUES ($1) RETURNING "version"  [["version", "20221025171544"]]
mastodon-init-db-start[24390]:   TRANSACTION (0.8ms)  COMMIT
mastodon-init-db-start[24390]:   ActiveRecord::InternalMetadata Load (0.5ms)  SELECT "ar_internal_metadata".* FROM "ar_internal_metadata" WHERE "ar_internal_metadata"."key" = $1 LIMIT $2  [["key", "environment"], ["LIMIT", 1]]
mastodon-init-db-start[24390]:    (0.5ms)  SELECT pg_advisory_unlock(5072919252516787455)
systemd[1]: mastodon-init-db.service: Deactivated successfully.
systemd[1]: Finished mastodon-init-db.service.
systemd[1]: mastodon-init-db.service: Consumed 5.985s CPU time, no IP traffic.

systemd[1]: Started Mastodon web.
puma[25190]: [25190] Puma starting in cluster mode...
puma[25190]: [25190] * Puma version: 5.6.5 (ruby 3.0.4-p208) ("Birdie's Version")
puma[25190]: [25190] *  Min threads: 5
puma[25190]: [25190] *  Max threads: 5
puma[25190]: [25190] *  Environment: production
puma[25190]: [25190] *   Master PID: 25190
puma[25190]: [25190] *      Workers: 2
puma[25190]: [25190] *     Restarts: (✔) hot (✖) phased
puma[25190]: [25190] * Preloading application
```
Without this change, services starting in parallel.
