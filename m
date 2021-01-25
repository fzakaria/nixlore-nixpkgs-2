From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] modules-closure.sh: rewrite to use modinfo + small rust program
Date: Mon, 25 Jan 2021 21:30:22 +0000
Message-ID: <109094.rc564056477@nixpkgs.nixlore.dev>
In-Reply-To: <109094.patch.d7f2fb4cff01@nixpkgs.nixlore.dev>
References: <109094@nixpkgs.nixlore.dev> <109094.patch.d7f2fb4cff01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109094#discussion_r564056477
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/modules-closure.nix b/pkgs/build-support/kernel/modules-closure.nix
> @@ -3,13 +3,16 @@
> [...]
> +let
> +  copy-closure =
> +    writers.writeRustBin "copy-closure" {} ./closure.rs;
> +in stdenvNoCC.mkDerivation {
>    name = kernel.name + "-shrunk";
>    builder = ./modules-closure.sh;
> -  nativeBuildInputs = [ nukeReferences kmod ];
> +  nativeBuildInputs = [ nukeReferences kmod copy-closure ];

The way `copy-closure` is used here, AFAIUI won't trigger splicing from `callPackage`. If I'm not mistaken, `writers` here will be for the host system in cross-compilation situations.

To fix, `pkgs.buildInputs.writers` should be used instead of `pkgs.writers`. (Or expose `copy-closure` outside of the derivation, and then splicing can happen.)

(Sorry, I cannot trivially test the assumption due to recent regressions with cross-compiling a NixOS image...)
