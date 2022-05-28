From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nimPackages cross-compilation fix
Date: Sat, 28 May 2022 13:47:48 +0000
Message-ID: <174601.rc884137313@nixpkgs.nixlore.dev>
In-Reply-To: <174601.patch.417a69a62887@nixpkgs.nixlore.dev>
References: <174601@nixpkgs.nixlore.dev> <174601.patch.417a69a62887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174601#discussion_r884137313
X-GitHub-Login: ghost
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

Always building for target makes sense, but `buildInputs` seems to automagically grab packages from `buildPackages` but for `depsBuildBuild` I manually need to take packages from `buildPackages.buildPackages`?
