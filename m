From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.cryptography:_fix_invalid_platf?= =?utf-8?q?orm_for_Rust_on_cross-=E2=80=A6?=
Date: Fri, 30 Dec 2022 20:33:31 +0000
Message-ID: <208401.rc1059513655@nixpkgs.nixlore.dev>
In-Reply-To: <208401.patch.4bbfa958862c@nixpkgs.nixlore.dev>
References: <208401@nixpkgs.nixlore.dev> <208401.patch.4bbfa958862c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208401#discussion_r1059513655
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
> @@ -69,6 +75,11 @@ buildPythonPackage rec {
>      pytz
>    ];
>  
> +  CARGO_BUILD_TARGET = "${rust.toRustTargetSpec stdenv.hostPlatform}";
> +  PYO3_CROSS_LIB_DIR = "${python}/lib/${python.libPrefix}";
> +  "CARGO_TARGET_${lib.toUpper (builtins.replaceStrings ["-"] ["_"] (rust.toRustTarget stdenv.hostPlatform))}_LINKER" =
> +    "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc";

```suggestion
  CARGO_BUILD_TARGET = rust.toRustTargetSpec stdenv.hostPlatform;
  PYO3_CROSS_LIB_DIR = "${python}/lib/${python.libPrefix}";
  "CARGO_TARGET_${lib.toUpper (builtins.replaceStrings ["-"] ["_"] (rust.toRustTarget stdenv.hostPlatform))}_LINKER" =
    "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc";
```

Are those generic variables we want to set?
If so we should move them to a setup-hook like maturin or setuptools-rust
