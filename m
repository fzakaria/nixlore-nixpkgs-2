From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] haxe: 3.4.6 -> 4.2.1
Date: Mon, 15 Mar 2021 23:45:19 +0000
Message-ID: <116302.rc594764658@nixpkgs.nixlore.dev>
In-Reply-To: <116302.patch.88f611fc1b4c@nixpkgs.nixlore.dev>
References: <116302@nixpkgs.nixlore.dev> <116302.patch.88f611fc1b4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116302#discussion_r594764658
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/haxe/default.nix b/pkgs/development/compilers/haxe/default.nix
> @@ -1,14 +1,10 @@
> -{ lib, stdenv, fetchgit, coreutils, ocamlPackages, zlib, pcre, neko }:
> -
> -let inherit (ocamlPackages) ocaml camlp4; in
> +{ lib, stdenv, fetchgit, coreutils, ocaml-ng, zlib, pcre, neko, mbedtls }:
>  
>  let
> -  generic = { version, sha256, prePatch }:
> +  generic = { version, sha256, buildInputs, prePatch }:

Why add this new configurable input if only one `haxe` version is exposed anyways?
