From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] factorio: add update script
Date: Sun, 29 Nov 2020 00:55:11 +0000
Message-ID: <105296.rc532125439@nixpkgs.nixlore.dev>
In-Reply-To: <105296.patch.8a63eaab52ab@nixpkgs.nixlore.dev>
References: <105296@nixpkgs.nixlore.dev> <105296.patch.8a63eaab52ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105296#discussion_r532125439
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/factorio/default.nix b/pkgs/games/factorio/default.nix
> @@ -59,72 +61,67 @@ let
> [...]
> -    };
> -    i686-linux = let bdist = bdistForArch { inUrl = "linux32"; inTar = "i386"; }; in {
> +  versions = (importJSON ./versions.json) // {
> +    i686-linux = {
>        alpha = {
> -        stable        = bdist { sha256 = "0nnfkxxqnywx1z05xnndgh71gp4izmwdk026nnjih74m2k5j086l"; version = "0.14.23"; withAuth = true; nameMut = asGz; };
> +        stable = rec {
> +          name         = "factorio_alpha_i386-${version}.tar.gz";

I think it is fine to drop this very old verison.
