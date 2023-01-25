From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timescaledb: 2.9.1 -> 2.9.2
Date: Wed, 25 Jan 2023 14:38:13 +0000
Message-ID: <212467.r1269478036@nixpkgs.nixlore.dev>
In-Reply-To: <212467@nixpkgs.nixlore.dev>
References: <212467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212467#pullrequestreview-1269478036
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Will be merging after I apply this formatting diff:

```diff
index 399d2822d29..7c9e8fa6959 100644
--- a/pkgs/servers/sql/postgresql/ext/timescaledb.nix
+++ b/pkgs/servers/sql/postgresql/ext/timescaledb.nix
@@ -2,13 +2,12 @@
 
 # # To enable on NixOS:
 # config.services.postgresql = let
-#   postgresql_package = pkgs.postgresql;
 #   # The postgresql pkgs has to be taken from the
 #   # postgresql package used, so the extensions
 #   # are built for the correct postgresql version.
-#   postgresql_packages = postgresql_package.pkgs;
+#   postgresqlPackages = config.services.postgresql.package.pkgs;
 # in {
-#   extraPlugins = with postgresql_packages; [ timescaledb ];
+#   extraPlugins = with postgresqlPackages; [ timescaledb ];
 #   settings.shared_preload_libraries = "timescaledb";
 # }
```

Thanks for your contributions (:

Reviewed-by: ckiee <ckiee@users.noreply.github.com>
