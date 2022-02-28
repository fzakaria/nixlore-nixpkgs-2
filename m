From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/matrix-synapse: migrate to rfc42 settings and formatter
Date: Mon, 28 Feb 2022 20:24:06 +0000
Message-ID: <158605.rc816224135@nixpkgs.nixlore.dev>
In-Reply-To: <158605.rc815501235@nixpkgs.nixlore.dev>
References: <158605@nixpkgs.nixlore.dev> <158605.rc815501235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158605#discussion_r816224135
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

Applied in [`b9a4444` (#158605)](https://github.com/NixOS/nixpkgs/pull/158605/commits/b9a4444ad7b407d1ee9d22ff28185b7e190b6622)
