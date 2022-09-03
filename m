From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Sat, 03 Sep 2022 02:23:56 +0000
Message-ID: <189539.rc962088486@nixpkgs.nixlore.dev>
In-Reply-To: <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r962088486
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-npm-deps/default.nix b/pkgs/build-support/node/fetch-npm-deps/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +        runHook postBuild
> +      '';
> +
> +      dontInstall = true;
> +
> +      outputHashMode = "recursive";
> +      outputHash = hash;
> +    } // args); # TODO: removeAttrs? what attrs?

I saw this in [`fetchCargoTarball`](https://github.com/NixOS/nixpkgs/blob/3ac8876ca335877e9d557aec2d8dd1923ee5bbab/pkgs/build-support/rust/fetch-cargo-tarball/default.nix#L85-L87) -- what's the benefit of removing the args it does? Should we remove any here?
