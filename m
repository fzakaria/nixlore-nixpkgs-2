From: "jdbaldry" <jdbaldry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Mon, 28 Nov 2022 18:04:30 +0000
Message-ID: <201562.rc1033878245@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1029435112@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1029435112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1033878245
X-GitHub-Login: jdbaldry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/osquery/flags.nix b/nixos/modules/services/monitoring/osquery/flags.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +with builtins;
> +with lib;
> +rec {
> +  # conf is the osquery configuration file used when the --config_plugin=filesystem.
> +  # filesystem is the osquery default value for the config_plugin flag.
> +  conf =
> +    if usingFilesystemConfigPlugin then

> I think I'd prefer to make this conditional on cfg.config not being empty. rather than anybody manually setting --config_plugin=filesystem.

I think this is a nice shorthand and I was thinking it would also save us writing an empty derivation if there are no settings. However, if `--config_plugin=filesystem` the service will log an error `Error reading config: config file does not exist` which is not fatal but I think would be nice to avoid.

> So: if cfg.config isn't empty, we'd set --config_plugin and --config_path. We could consider a lib.warnIf when users try to set --config_plugin or --config_path (unless cfg.config is empty).

I'm not keen on the idea of warning about valid configuration. I do think it would be useful to note if a user is configures the `settings` option AND has explicitly set `--config_plugin` to something other than `filesystem`. That warning would let them know that their configuration is going to be ineffective.
