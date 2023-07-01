From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: 2.06 -> unstable-2023-07-03
Date: Sat, 01 Jul 2023 13:14:55 +0000
Message-ID: <240887.rc1248830852@nixpkgs.nixlore.dev>
In-Reply-To: <240887.patch.163b243c2a1c@nixpkgs.nixlore.dev>
References: <240887@nixpkgs.nixlore.dev> <240887.patch.163b243c2a1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240887#discussion_r1248830852
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grub/default.nix b/pkgs/tools/misc/grub/default.nix
> @@ -42,8 +40,12 @@ let
>    canEfi = lib.any (system: stdenv.hostPlatform.system == system) (lib.mapAttrsToList (name: _: name) efiSystemsBuild);
>    inPCSystems = lib.any (system: stdenv.hostPlatform.system == system) (lib.mapAttrsToList (name: _: name) pcSystems);
>  
> -  version = "2.06";
> -
> +  gnulib = fetchFromSavannah {
> +    repo = "gnulib";
> +    # NOTE: keep in sync with bootstrap.conf!

Can we check this with a grep or so?
