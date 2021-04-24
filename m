From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Sat, 24 Apr 2021 19:51:20 +0000
Message-ID: <119942.rc619701778@nixpkgs.nixlore.dev>
In-Reply-To: <119942.patch.0e00acafe9dc@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev> <119942.patch.0e00acafe9dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#discussion_r619701778
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hello/default.nix b/pkgs/applications/misc/hello/default.nix
> @@ -1,11 +1,11 @@
> -{ lib, stdenv, fetchurl }:
> +{ lib, runCommand, stdenv, fetchurl }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation ({ this, ... }: {

i don't like the overhead this adds. the derivation gets a lot less readable
