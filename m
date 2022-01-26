From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Provide NSS modules globally, make nscd unnecessary (v2)
Date: Wed, 26 Jan 2022 12:37:04 +0000
Message-ID: <155655.rc792593513@nixpkgs.nixlore.dev>
In-Reply-To: <155655.patch.ac1b307154bb@nixpkgs.nixlore.dev>
References: <155655@nixpkgs.nixlore.dev> <155655.patch.ac1b307154bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155655#discussion_r792593513
X-GitHub-Login: andir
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

So this will "leak" symlinks over time as glibc versions change? Couldn't this be part of /run/current-system?
