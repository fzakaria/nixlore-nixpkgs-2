From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build2: init at 0.13.0
Date: Wed, 01 Sep 2021 07:57:08 +0000
Message-ID: <136103.rc699973173@nixpkgs.nixlore.dev>
In-Reply-To: <136103.rc698035881@nixpkgs.nixlore.dev>
References: <136103@nixpkgs.nixlore.dev> <136103.rc698035881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136103#discussion_r699973173
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/build2/default.nix b/pkgs/development/tools/build-managers/build2/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +let
> +  version = "0.13.0";
> +in
> +stdenv.mkDerivation {
> +  pname = "build2";
> +  inherit version;
> +
> +  src = fetchurl {

> This tarball is an amalgamation which vendors the dependencies (libbutl, libpkgconf) and bootstraps the build2 toolchain. IMO this should only be used as a bootstrap derivation for the final build2 and enforced with disallowedReferences.

This would require to build the toolchain once with the vendored deps and then a second time purely in nixpkgs with https://github.com/NixOS/nixpkgs/blob/5da845a7e06ad35a181c532c1469e00df60288f6/pkgs/applications/editors/neovim/default.nix#L95 set.

This makes sure that when the final build contains a reference to the bootstratp tools the build fails.
