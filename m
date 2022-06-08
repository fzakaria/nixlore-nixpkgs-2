From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nimPackages cross-compilation fix
Date: Wed, 08 Jun 2022 03:31:20 +0000
Message-ID: <174601.rc891884785@nixpkgs.nixlore.dev>
In-Reply-To: <174601.rc884137313@nixpkgs.nixlore.dev>
References: <174601@nixpkgs.nixlore.dev> <174601.rc884137313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174601#discussion_r891884785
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

That sounds good, but then `overrideScope'` is missing?
