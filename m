From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timescaledb: 2.9.1 -> 2.9.2
Date: Wed, 25 Jan 2023 07:01:43 +0000
Message-ID: <212467.rc1086263800@nixpkgs.nixlore.dev>
In-Reply-To: <212467.rc1085815909@nixpkgs.nixlore.dev>
References: <212467@nixpkgs.nixlore.dev> <212467.rc1085815909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212467#discussion_r1086263800
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/timescaledb.nix b/pkgs/servers/sql/postgresql/ext/timescaledb.nix
> @@ -8,7 +8,7 @@

With this sequence of commands, it did run for me:
```
git fetch upstream pull/212467/head:pr_update_timescaledb_2.9.2
git switch pr_update_timescaledb_2.9.2
git apply - <<EOF                                                                              
∙ index 7e0a82c3882..7cb05fa18a1 100644                                                                            
--- a/nixos/tests/postgresql.nix                                                                                   
+++ b/nixos/tests/postgresql.nix                                                                                   
@@ -32,6 +32,10 @@ let                                                                                             
         services.postgresql = {                                                                                   
           enable = true;                                                                                          
           package = postgresql-package;                                                                                                                                                                                                
+          extraPlugins = with postgresql-package.pkgs; [                                                          
+            timescaledb                                                                                                                                                                                                                
+          ];                                                                                                              
+          settings.shared_preload_libraries = "timescaledb";                                                      
         };                                                                                                                 
                                                                                                                   
         services.postgresqlBackup = {                                                                             
                                                                                                                    
EOF
nix build --rebuild -L -f nixos/tests/postgresql.nix postgresql_13
```
pay attention how `timescaledb` is taken from `postgresql-package.pkgs`.
