From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy3Packages.cryptography: fix build under pypy
Date: Mon, 26 Jun 2023 22:06:58 +0000
Message-ID: <240006.rc1242865424@nixpkgs.nixlore.dev>
In-Reply-To: <240006.patch.afecc9a625fa@nixpkgs.nixlore.dev>
References: <240006@nixpkgs.nixlore.dev> <240006.patch.afecc9a625fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240006#discussion_r1242865424
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
> @@ -54,12 +54,12 @@ buildPythonPackage rec {
> [...]
> -    pkg-config
>    ] ++ [
>      rustPlatform.cargoSetupHook
>      setuptools-rust
>      cargo
>      rustc
> +    pkg-config
>    ];

```suggestion
  nativeBuildInputs = [
    cargo
    pkg-config
    rustc
    rustPlatform.cargoSetupHook
    setuptools-rust
  ] ++ lib.optionals (!isPyPy) [
    cffi
  ];
```

Would love if this were turned around.
