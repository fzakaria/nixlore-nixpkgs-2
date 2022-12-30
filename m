From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.cryptography:_fix_invalid_platf?= =?utf-8?q?orm_for_Rust_on_cross-=E2=80=A6?=
Date: Fri, 30 Dec 2022 20:33:11 +0000
Message-ID: <208401.rc1059513566@nixpkgs.nixlore.dev>
In-Reply-To: <208401.patch.4bbfa958862c@nixpkgs.nixlore.dev>
References: <208401@nixpkgs.nixlore.dev> <208401.patch.4bbfa958862c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208401#discussion_r1059513566
X-GitHub-Login: Artturin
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

i recommend adding a setup hook to setuptools-rust that does these

```nix
  CARGO_BUILD_TARGET_TARGET = "${rust.toRustTargetSpec targetPackages.stdenv.hostPlatform}";
  PYO3_CROSS_LIB_DIR_TARGET = "${targetPackages.python}/lib/${targetPackages.python.libPrefix}";
  CARGO_LINKER_VAR = "CARGO_TARGET_${lib.toUpper (builtins.replaceStrings ["-"] ["_"] (rust.toRustTarget targetPackages.stdenv.hostPlatform))}_LINKER"
	TARGET_LINKER = "${targetPackages.stdenv.cc}/bin/${targetPackages.stdenv.cc.targetPrefix}cc";
```
add the above to the setuptools-rust and a setup hook that exports them

```sh
export CARGO_BUILD_TARGET_TARGET=@CARGO_BUILD_TARGET@
export PYO3_CROSS_LIB_DIR_TARGET=@PYO3_CROSS_LIB_DIR@
export @CARGO_LINKER_VAR@=@TARGET_LINKER@
```
