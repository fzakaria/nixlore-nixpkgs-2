From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaufkauflist: init at 1.0.0
Date: Sat, 14 Jan 2023 18:46:08 +0000
Message-ID: <208964.rc1070381767@nixpkgs.nixlore.dev>
In-Reply-To: <208964.rc1068227014@nixpkgs.nixlore.dev>
References: <208964@nixpkgs.nixlore.dev> <208964.rc1068227014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208964#discussion_r1070381767
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kaufkauflist/default.nix b/pkgs/applications/misc/kaufkauflist/default.nix
> @@ -0,0 +1,51 @@
> +{ lib, buildGoModule, fetchFromGitHub, esbuild, buildNpmPackage, fetchFromGitea }:
> +
> +let
> +  esbuild' = esbuild.override {
> +    buildGoModule = args: buildGoModule (args // rec {

There's no concept of a web target in Nixpkgs. Essentially, every package is expected to be different for every supported system (aarch64-linux, aarch64-darwin, etc.). Given this, when building `pkgsCross.aarch64-linux.kaufkauflist` on an x86_64-linux system without referencing `buildPackages`, the esbuild binary will be for aarch64-linux, which can't be run on the build system.
