From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Mon, 05 Sep 2022 18:54:58 +0000
Message-ID: <189539.rc963092224@nixpkgs.nixlore.dev>
In-Reply-To: <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r963092224
X-GitHub-Login: IvarWithoutBones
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

Should probably use `lib.cleanSource` just to be safe:
```suggestion
    src = lib.cleanSource ./.;
```
