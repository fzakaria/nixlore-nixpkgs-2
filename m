From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-cryptography: fix cross
Date: Fri, 14 Apr 2023 15:30:26 +0000
Message-ID: <226120.rc1166982534@nixpkgs.nixlore.dev>
In-Reply-To: <226120.rc1166493222@nixpkgs.nixlore.dev>
References: <226120@nixpkgs.nixlore.dev> <226120.rc1166493222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226120#discussion_r1166982534
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
> @@ -46,15 +51,26 @@ buildPythonPackage rec {
> [...]
>    nativeBuildInputs = lib.optionals (!isPyPy) [
>      cffi
>    ] ++ [
> -    rustPlatform.cargoSetupHook
> -    setuptools-rust
> -  ] ++ (with rustPlatform; [ rust.cargo rust.rustc ]);
> +    cargo
> +    rustc

`rustPlatform` breaks splicing, ~which is why #212795 needs that `CARGO_BUILD_TARGET` hack.~ actually #212795 does the same thing.

We should stop using `rustPlatform.cargo` and `rustPlatform.rustc`.  The splicing magic only seems to work for arguments that are passed directly rather than by reference through an attrset.

@Artturin can probably explain this better, he actually understands it while I just pretend to.
