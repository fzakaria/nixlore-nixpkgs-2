From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Provide NSS modules globally, make nscd unnecessary (v2)
Date: Wed, 26 Jan 2022 13:23:32 +0000
Message-ID: <155655.rc792629636@nixpkgs.nixlore.dev>
In-Reply-To: <155655.rc792593513@nixpkgs.nixlore.dev>
References: <155655@nixpkgs.nixlore.dev> <155655.rc792593513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155655#discussion_r792629636
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nsswitch.nix b/nixos/modules/config/nsswitch.nix
> @@ -93,14 +73,11 @@ with lib;
> [...]
> -        assertion = config.system.nssModules.path != "" -> config.services.nscd.enable;
> -        message = "Loading NSS modules from system.nssModules (${config.system.nssModules.path}), requires services.nscd.enable being set to true.";
> -      }
> +    # Provide NSS modules at a platform-specific path in /run
> +    systemd.tmpfiles.rules = let
> +      glibcPlatform = "${if pkgs.stdenv.hostPlatform.is64bit then "64" else "32"}-${pkgs.glibc.version}";
> +    in [
> +      "L+ /run/nss-modules-${glibcPlatform} - - - - ${config.system.nssModules.path}"

This will create symlinks to nix store paths there (until it's rebooted). Nix might eventually garbage collect them away, I'm not sure if `/run` is checked. In that case, the NSS lookup will fail using that NSS module, which is probably still better than segfaulting ;-)

Having these NSS moduels inside /run/current-system would mean one would need to keep multiple glibc versions around as part of the system closure.

As this is only meant to prevent breakage of still running old versions of binaries, compiled against an old glibc (and even those will use nscd by default), I'd consider this to be not much of a problem.
