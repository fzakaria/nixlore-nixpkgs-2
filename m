From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-cryptography: fix cross
Date: Fri, 14 Apr 2023 16:09:02 +0000
Message-ID: <226120.rc1167028861@nixpkgs.nixlore.dev>
In-Reply-To: <226120.rc1166493222@nixpkgs.nixlore.dev>
References: <226120@nixpkgs.nixlore.dev> <226120.rc1166493222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226120#discussion_r1167028861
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

It would be similar to https://github.com/NixOS/nixpkgs/issues/211340 but it's not the issue here because those attrs are spliced correctly pkgsCross.aarch64-multiplatform.__splicedPackages.rustPlatform.rust.rustc.__spliced (because they're not inside a derivation, read through the issue.)

```
nix-repl> pkgsCross.aarch64-multiplatform.python3Packages.cryptography.nativeBuildInputs
[ ... «derivation /nix/store/7zsx9k68akrnhbznhr2q63fcxv853ksv-cargo-setup-hook.sh.drv» «derivation /nix/store/31rhagc1nqf5d0wdjwvc0hbg3dg71xcl-python3.10-setuptools-rust-1.5.2.drv» «derivation /nix/store/1977acij72524vy0c8ij19ng7nzrf6yv-cargo-1.68.2.drv» «derivation /nix/store/b0lpygng67j4iww09wr9c45gl66vs84d-rustc-1.68.2.drv» ]
```

no aarch64-unknown-linux-gnu suffix so they should be for build
