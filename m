From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mysides: new package for darwin
Date: Wed, 02 Feb 2022 05:45:52 +0000
Message-ID: <155053.rc797291617@nixpkgs.nixlore.dev>
In-Reply-To: <155053.patch.243eab4832a8@nixpkgs.nixlore.dev>
References: <155053@nixpkgs.nixlore.dev> <155053.patch.243eab4832a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155053#discussion_r797291617
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/mysides/default.nix b/pkgs/os-specific/darwin/mysides/default.nix
> @@ -0,0 +1,36 @@
> +{ lib, stdenv, fetchurl, libarchive, p7zip }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "mysides";
> +  version = "1.0.1";
> +
> +  src = fetchurl {
> +    url = "https://github.com/mosen/mysides/releases/download/v${version}/mysides-${version}.pkg";

Would you consider trying to build from sources with `fetchFromGithub` and `xcbuildHook`?
