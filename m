From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Mon, 05 Sep 2022 18:35:33 +0000
Message-ID: <189539.rc963086705@nixpkgs.nixlore.dev>
In-Reply-To: <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r963086705
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/default.nix b/pkgs/build-support/node/build-npm-package/default.nix
> @@ -0,0 +1,35 @@
> +{ lib, stdenv, fetchNpmDeps, callPackage, nodejs }:
> +
> +{ name ? "${args.pname}-${args.version}"

This should probably include `npmBuildScript` and other flags effecting `buildNpmPackage`, just so its a bit clearer what influences the builder without having to read through the hooks.

This would be partially fixed when documentation gets added, but I still see value in having it be clear from the code itself as well. I personally usually end up looking at that rather than the documentation.

For that reason I also think adding comments here as to what the flags do is a good idea.
