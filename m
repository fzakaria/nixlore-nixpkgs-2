From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/matrix-synapse: migrate to rfc42 settings and formatter
Date: Mon, 14 Feb 2022 18:06:45 +0000
Message-ID: <158605.rc806110274@nixpkgs.nixlore.dev>
In-Reply-To: <158605.patch.f799a02bca5a@nixpkgs.nixlore.dev>
References: <158605@nixpkgs.nixlore.dev> <158605.patch.f799a02bca5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158605#discussion_r806110274
X-GitHub-Login: D4ndellion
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

I think this is problematic due to things like:

```
# How long to keep redacted events in unredacted form in the database. After
# this period redacted events get replaced with their redacted form in the DB.
#
# Defaults to `7d`. Set to `null` to disable.
#
#redaction_retention_period: 28d
```

it sucks that there really is no better way of getting this functionality

or is this solved by setting options to empty string?
