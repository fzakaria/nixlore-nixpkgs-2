From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-cryptography: fix cross
Date: Thu, 20 Apr 2023 19:48:49 +0000
Message-ID: <226120.rc1173023532@nixpkgs.nixlore.dev>
In-Reply-To: <226120.rc1166493222@nixpkgs.nixlore.dev>
References: <226120@nixpkgs.nixlore.dev> <226120.rc1166493222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226120#discussion_r1173023532
X-GitHub-Login: Artturin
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

> Your passthru hack is the same kind of thing: sure, it works, but for reasons that 99% of the people reading the code will not understand. It is a footgun.

It's not a hack, it's just for inspecting the attrset and showing that the package attrs have __spliced.
