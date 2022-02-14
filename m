From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/matrix-synapse: migrate to rfc42 settings and formatter
Date: Mon, 14 Feb 2022 19:08:40 +0000
Message-ID: <158605.rc806156688@nixpkgs.nixlore.dev>
In-Reply-To: <158605.rc806110274@nixpkgs.nixlore.dev>
References: <158605@nixpkgs.nixlore.dev> <158605.rc806110274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158605#discussion_r806156688
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
> @@ -4,120 +4,19 @@ with lib;
> [...]
> -  usePostgresql = cfg.database_type == "psycopg2";
> -  logConfigFile = pkgs.writeText "log_config.yaml" cfg.logConfig;
> -  mkResource = r: ''{names: ${builtins.toJSON r.names}, compress: ${boolToString r.compress}}'';
> -  mkListener = l: ''{port: ${toString l.port}, bind_address: "${l.bind_address}", type: ${l.type}, tls: ${boolToString l.tls}, x_forwarded: ${boolToString l.x_forwarded}, resources: [${concatStringsSep "," (map mkResource l.resources)}]}'';
> +  format = pkgs.formats.yaml {};
> +
> +  # remove null values from the final configuration
> +  finalSettings = lib.converge (lib.filterAttrsRecursive (_: v: ! elem v [ null ])) cfg.settings;

You could get away with setting `"null"` as a string, as opposed to `null` the null type. That's not really pretty, but I don't have any great ideas right now how to improve on that.
