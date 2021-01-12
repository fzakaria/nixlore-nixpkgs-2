From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/redshift: use config file instead of passing parameters, using RFC42
Date: Tue, 12 Jan 2021 22:58:24 +0000
Message-ID: <108739.rc556152469@nixpkgs.nixlore.dev>
In-Reply-To: <108739.rc556065166@nixpkgs.nixlore.dev>
References: <108739@nixpkgs.nixlore.dev> <108739.rc556065166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108739#discussion_r556152469
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
> @@ -88,51 +71,101 @@ in {
> [...]
> +        message = ''Both [redshift] and [general] sections found in settings. For gammastep use "general = {}" instead of "redshift = {}" in "server.redshift.settings".'';
> +      }
> +      {
> +        assertion = (pathExists fullExecutable);
> +        message = ''Executable not found. Are you using "/bin/redshift" for "pkgs.redshift" or "/bin/gammastep" for "pkgs.gammastep"?'';
> +      }
> +      {
> +        assertion = (cfg.settings ? ${mainSection}.dawn-time) == (cfg.settings ? ${mainSection}.dusk-time);

I will use `redshift` just to keep one standard (i.e.: avoid errors in future in case someone needs to change this module).
