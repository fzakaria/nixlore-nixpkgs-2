From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] isabelle: Use vampire and eprover from nixpkgs
Date: Sun, 02 Jan 2022 19:52:32 +0000
Message-ID: <153190.rc777247883@nixpkgs.nixlore.dev>
In-Reply-To: <153190.rc777246577@nixpkgs.nixlore.dev>
References: <153190@nixpkgs.nixlore.dev> <153190.rc777246577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153190#discussion_r777247883
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/isabelle/default.nix b/pkgs/applications/science/logic/isabelle/default.nix
> @@ -1,7 +1,8 @@
> -{ lib, stdenv, fetchurl, perl, perlPackages, makeWrapper, nettools, java, polyml, z3, veriT, rlwrap, makeDesktopItem }:
> +{ lib, stdenv, fetchurl, nettools, java, polyml, z3, veriT, vampire, eprover, rlwrap, makeDesktopItem }:
>  # nettools needed for hostname
> -
> -stdenv.mkDerivation rec {
> +let
> +  eprover-ho = eprover.override { enableHO = true; };

done
