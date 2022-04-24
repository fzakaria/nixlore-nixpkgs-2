From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libraw: switch the default back to 0.20
Date: Sun, 24 Apr 2022 19:21:02 +0000
Message-ID: <170108.rc857168236@nixpkgs.nixlore.dev>
In-Reply-To: <170108.rc857166127@nixpkgs.nixlore.dev>
References: <170108@nixpkgs.nixlore.dev> <170108.rc857166127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170108#discussion_r857168236
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libraw/default.nix b/pkgs/development/libraries/libraw/default.nix
> @@ -1,14 +1,14 @@
>  { lib, stdenv, fetchFromGitHub, autoreconfHook, lcms2, pkg-config }:
>  
> -stdenv.mkDerivation {
> +stdenv.mkDerivation rec {

Ah right.  The first commit needed that to inherit version, but it's not needed anymore after the second commit.
