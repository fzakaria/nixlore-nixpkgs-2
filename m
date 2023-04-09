From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: adding advanced logs configuration
Date: Sun, 09 Apr 2023 16:39:23 +0000
Message-ID: <224654.rc1161311506@nixpkgs.nixlore.dev>
In-Reply-To: <224654.patch.c53c3948e3ce@nixpkgs.nixlore.dev>
References: <224654@nixpkgs.nixlore.dev> <224654.patch.c53c3948e3ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224654#discussion_r1161311506
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -313,6 +313,51 @@ with lib;
> [...]
> +        stderr =  mkOption { type = bool; default = false; description = lib.mdDoc "Selects the standard error file"; };
> +      }; });
> +      default = [];
> +      description = lib.mdDoc ''
> +        Configures logging. Several logs can be specified on the same configuration level.
> +        The second parameter determines the level of logging, and can be one of
> +        the following: `debug`, `info`, `notice`, `warn`, `error`, `crit`, `alert`,
> +        or `emerg. Log levels above are listed in the order of increasing severity. Setting a

We don't need to repeat the possible values as they will be shown in the doc
