From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nimPackages cross-compilation fix
Date: Sun, 05 Jun 2022 19:44:21 +0000
Message-ID: <174601.rc889729390@nixpkgs.nixlore.dev>
In-Reply-To: <174601.rc884137313@nixpkgs.nixlore.dev>
References: <174601@nixpkgs.nixlore.dev> <174601.rc884137313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174601#discussion_r889729390
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/nim-packages.nix b/pkgs/top-level/nim-packages.nix
> @@ -1,12 +1,14 @@
> [...]
>    let callPackage = self.callPackage;
>    in {
>      inherit nim;
>      nim_builder = callPackage ../development/nim-packages/nim_builder { };
>      buildNimPackage =
> -      callPackage ../development/nim-packages/build-nim-package { };
> +      callPackage ../development/nim-packages/build-nim-package {
> +        inherit (buildPackages.buildPackages.nimPackages) nim_builder;

makeScope breaks splicing, ie the mechanism that makes `nativeBuildInputs = [ foo ]` and `buildInputs = [ foo ]` pick a different derivation.
