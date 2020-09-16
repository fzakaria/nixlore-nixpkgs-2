From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromaprint: add darwin compatibility
Date: Wed, 16 Sep 2020 06:28:53 +0000
Message-ID: <98057.rc489193136@nixpkgs.nixlore.dev>
In-Reply-To: <98057.patch.3a5b71b76e6a@nixpkgs.nixlore.dev>
References: <98057@nixpkgs.nixlore.dev> <98057.patch.3a5b71b76e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98057#discussion_r489193136
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/chromaprint/default.nix b/pkgs/development/libraries/chromaprint/default.nix
> @@ -1,6 +1,7 @@
> -{ stdenv, fetchurl, cmake, boost, ffmpeg }:
> +{ lib, stdenv, fetchurl, cmake, boost, ffmpeg, zlib }:
> 
> -stdenv.mkDerivation rec {
> +let frameworks = (import <nixpkgs> {}).darwin.apple_sdk.frameworks;

Do not import `<nixpkgs>` from within nixpkgs, add `darwin` to the function arguments on line 1.
