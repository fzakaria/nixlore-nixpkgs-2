From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/redshift: use config file instead of passing parameters, using RFC42
Date: Tue, 12 Jan 2021 20:25:53 +0000
Message-ID: <108739.rc556064874@nixpkgs.nixlore.dev>
In-Reply-To: <108739.patch.8e5f670aa2d7@nixpkgs.nixlore.dev>
References: <108739@nixpkgs.nixlore.dev> <108739.patch.8e5f670aa2d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108739#discussion_r556064874
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
> @@ -88,51 +71,101 @@ in {
> [...]
> +      {
> +        assertion = (cfg.settings ? "redshift") != (cfg.settings ? "general");
> +        message = ''Both [redshift] and [general] sections found in settings. For gammastep use "general = {}" instead of "redshift = {}" in "server.redshift.settings".'';
> +      }
> +      {
> +        assertion = (pathExists fullExecutable);
> +        message = ''Executable not found. Are you using "/bin/redshift" for "pkgs.redshift" or "/bin/gammastep" for "pkgs.gammastep"?'';
> +      }

This should be removed, because checking whether a derivation path exists can only be done after the derivation is built, meaning in order to evaluate such a NixOS configuration, Nix needs to first evaluate to this point, then build the derivation, then evaluate again, which should be avoided because it's slow.
