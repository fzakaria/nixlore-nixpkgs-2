From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.cryptography:_fix_invalid_platf?= =?utf-8?q?orm_for_Rust_on_cross-=E2=80=A6?=
Date: Fri, 30 Dec 2022 20:45:15 +0000
Message-ID: <208401.rc1059515858@nixpkgs.nixlore.dev>
In-Reply-To: <208401.rc1059513655@nixpkgs.nixlore.dev>
References: <208401@nixpkgs.nixlore.dev> <208401.rc1059513655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208401#discussion_r1059515858
X-GitHub-Login: Cynerd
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

That is the question... I took those variables from here https://github.com/PyO3/setuptools-rust/blob/main/.github/workflows/ci.yml#L270 and here https://github.com/PyO3/setuptools-rust/issues/294#issuecomment-1264326401. The `CARGO_BUILD_TARGET` and `PYO3_CROSS_LIB_DIR` seem reasonable, but I am not sure about `CARGO_TARGET_*`. It is kind of weird to have to specify the linker. No other package except of `crosvm` has to do this (that is where I took it from anyway).
