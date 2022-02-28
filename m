From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/matrix-synapse: migrate to rfc42 settings and formatter
Date: Mon, 28 Feb 2022 20:10:13 +0000
Message-ID: <158605.rc816215611@nixpkgs.nixlore.dev>
In-Reply-To: <158605.rc815501235@nixpkgs.nixlore.dev>
References: <158605@nixpkgs.nixlore.dev> <158605.rc815501235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158605#discussion_r816215611
X-GitHub-Login: mweinelt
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

Wondering if reusing that same expression within `literalExpression` is fine or not because it uses `cfg.dataDir` and `cfg.settings.database.name`

```patch
@@ -490,6 +492,12 @@ in {
                 sqlite3 = "${cfg.dataDir}/homeserver.db";
                 psycopg2 = "matrix-synapse";
               }.${cfg.settings.database.name};
+              defaultText = literalExpression ''
+              {
+                sqlite3 = "${cfg.dataDir}/homeserver.db";
+                psycopg2 = "matrix-synapse";
+              }.${cfg.settings.database.name};
+              '';
               description = ''
                 Name of the database when using the psycopg2 backend,
                 path to the database location when using sqlite3.
```
