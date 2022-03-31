From: "sledgehammervampire" <sledgehammervampire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isabelle: make closer to upstream
Date: Thu, 31 Mar 2022 13:50:09 +0000
Message-ID: <157629.rc839629363@nixpkgs.nixlore.dev>
In-Reply-To: <157629.rc839527794@nixpkgs.nixlore.dev>
References: <157629@nixpkgs.nixlore.dev> <157629.rc839527794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157629#discussion_r839629363
X-GitHub-Login: sledgehammervampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/isabelle/default.nix b/pkgs/applications/science/logic/isabelle/default.nix
> @@ -1,6 +1,38 @@
> -{ lib, stdenv, fetchurl, coreutils, nettools, java, scala, polyml, z3, veriT, vampire, eprover-ho, naproche, rlwrap, perl, makeDesktopItem, isabelle-components, isabelle, symlinkJoin }:
> +{ lib, stdenv, fetchurl, coreutils, nettools, java, scala, polyml, z3, veriT, vampire, eprover-ho, naproche, rlwrap, perl, makeDesktopItem, isabelle-components, isabelle, symlinkJoin, fetchhg, runCommand }:
>  # nettools needed for hostname
>  
> +let
> +  sha1 = stdenv.mkDerivation {
> +    name = "isabelle-sha1";

I've decided to specify the version as `2021-1`.
