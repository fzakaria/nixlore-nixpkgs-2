From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblinear: 2.30 -> 2.40
Date: Fri, 31 Jul 2020 18:29:54 +0000
Message-ID: <93759.rc463766431@nixpkgs.nixlore.dev>
In-Reply-To: <93759.rc463760638@nixpkgs.nixlore.dev>
References: <93759@nixpkgs.nixlore.dev> <93759.rc463760638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93759#discussion_r463766431
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/liblinear/default.nix b/pkgs/development/libraries/liblinear/default.nix
> @@ -1,35 +1,37 @@
> -{ stdenv, fetchurl, fixDarwinDylibNames }:
> +{ stdenv, fetchFromGitHub, fixDarwinDylibNames }:
>  
> -stdenv.mkDerivation rec {
> +let
> +  soVersion = "4";

I think they just bump the `SONAME` when there is an ABI change, but they don't bump the major version.
