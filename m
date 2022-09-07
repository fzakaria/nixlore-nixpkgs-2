From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Wed, 07 Sep 2022 01:57:54 +0000
Message-ID: <189539.rc964312284@nixpkgs.nixlore.dev>
In-Reply-To: <189539.rc963092224@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.rc963092224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r964312284
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-npm-deps/default.nix b/pkgs/build-support/node/fetch-npm-deps/default.nix
> @@ -0,0 +1,52 @@
> +{ lib, stdenv, rustPlatform, Security }:
> +
> +rec {
> +  fetch-npm-deps = rustPlatform.buildRustPackage {
> +    pname = "fetch-npm-deps";
> +    version = (lib.importTOML ./Cargo.toml).package.version;
> +
> +    src = ./.;

I went with a slightly different, more specific filter. I may just tack on `lib.cleanSource` since they can be composed just fine, but not sure.
