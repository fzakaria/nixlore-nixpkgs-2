From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/matrix-synapse: migrate to rfc42 settings and formatter
Date: Mon, 28 Feb 2022 20:17:46 +0000
Message-ID: <158605.rc816220178@nixpkgs.nixlore.dev>
In-Reply-To: <158605.rc815501235@nixpkgs.nixlore.dev>
References: <158605@nixpkgs.nixlore.dev> <158605.rc815501235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158605#discussion_r816220178
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-synapse.nix b/nixos/modules/services/matrix/matrix-synapse.nix
> @@ -0,0 +1,768 @@
> [...]
> +            };
> +
> +            database.args.database = mkOption {
> +              type = types.str;
> +              default = {
> +                sqlite3 = "${cfg.dataDir}/homeserver.db";
> +                psycopg2 = "matrix-synapse";
> +              }.${cfg.settings.database.name};

you'll have to quote all references to `config` or `pkgs`, but that's probably better anyway since it doesn't give the impression of some values being constant when they're actually dependent. as a shortcut to generate the proper strings for options in submodules the `options` gained a `__toString` as well (many modules define `opts = options.${module}` similar to `cfg` for convenience):
```patch
@@ -490,6 +492,12 @@ in {
                 sqlite3 = "${cfg.dataDir}/homeserver.db";
                 psycopg2 = "matrix-synapse";
               }.${cfg.settings.database.name};
+              defaultText = literalExpression ''
+              {
+                sqlite3 = "''${${options.matrix-synapse.dataDir}}/homeserver.db";
+                psycopg2 = "matrix-synapse";
+              }.''${${options.matrix-synapse.settings}.database.name};
+              '';
               description = ''
                 Name of the database when using the psycopg2 backend,
                 path to the database location when using sqlite3.
```
