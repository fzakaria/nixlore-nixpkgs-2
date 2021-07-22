From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.tezos-*: init at 8.3
Date: Thu, 22 Jul 2021 13:39:29 +0000
Message-ID: <130640.rc674804507@nixpkgs.nixlore.dev>
In-Reply-To: <130640.rc673990405@nixpkgs.nixlore.dev>
References: <130640@nixpkgs.nixlore.dev> <130640.rc673990405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130640#discussion_r674804507
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tezos-rust-libs/default.nix b/pkgs/development/libraries/tezos-rust-libs/default.nix
> @@ -19,10 +19,11 @@ rustPlatform.buildRustPackage rec {
> [...]
> -    mkdir $out/lib/tezos-rust-libs
>      cp -r rustc-bls12-381/include $out/include
> -    cp $out/lib/librustc_bls12_381.a $out/lib/tezos-rust-libs
> -    cp $out/lib/librustzcash.a $out/lib/tezos-rust-libs
> +    cp -r librustzcash/include $out
> +    cp -r $out/lib $out/tmp
> +    mkdir $out/lib/tezos-rust-libs
> +    mv $out/tmp/ $out/lib/tezos-rust-libs/

It does, particularly because the authors went through the trouble of writing a `.install` file that is precisely meant to be consumed by such a tool. However, said file seems very fragile so you manual post-install script is probably better.
