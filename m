From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qdirstat: 1.6.1 -> 1.7
Date: Wed, 29 Jul 2020 09:14:25 +0000
Message-ID: <94031.rc462156700@nixpkgs.nixlore.dev>
In-Reply-To: <94031.rc462133655@nixpkgs.nixlore.dev>
References: <94031@nixpkgs.nixlore.dev> <94031.rc462133655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94031#discussion_r462156700
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qdirstat/default.nix b/pkgs/applications/misc/qdirstat/default.nix
> @@ -3,7 +3,7 @@
>  , makeWrapper, perlPackages, mkDerivation }:
>  
>  let
> -  version = "1.6.1";
> +  version = "1.7";
>  in mkDerivation rec {

I would do this instead
```nix
{ stdenv, fetchFromGitHub, qmake
, coreutils, xdg_utils, bash
, makeWrapper, perlPackages, mkDerivation }:

mkDerivation rec {
  pname = "qdirstat";
  version = "1.7";
```
