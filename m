From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Sat, 03 Sep 2022 02:27:10 +0000
Message-ID: <189539.rc962088790@nixpkgs.nixlore.dev>
In-Reply-To: <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r962088790
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-npm-deps/default.nix b/pkgs/build-support/node/fetch-npm-deps/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    { name ? "npm-deps"
> +    , src ? null
> +    , srcs ? [ ]
> +    , patches ? [ ]
> +    , sourceRoot ? [ ]
> +    , hash ? ""
> +    , ...
> +    } @ args: stdenv.mkDerivation ({

I'm not sure why these are set to their default/empty values in [`fetchCargoTarball`](https://github.com/NixOS/nixpkgs/blob/3ac8876ca335877e9d557aec2d8dd1923ee5bbab/pkgs/build-support/rust/fetch-cargo-tarball/default.nix#L20-L28)... I did it here anyways, though I'm guessing they can probably be removed (both here and in `fetchCargoTarball`).
