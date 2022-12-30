From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.cryptography:_fix_invalid_platf?= =?utf-8?q?orm_for_Rust_on_cross-=E2=80=A6?=
Date: Fri, 30 Dec 2022 20:34:00 +0000
Message-ID: <208401.rc1059513733@nixpkgs.nixlore.dev>
In-Reply-To: <208401.patch.4bbfa958862c@nixpkgs.nixlore.dev>
References: <208401@nixpkgs.nixlore.dev> <208401.patch.4bbfa958862c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208401#discussion_r1059513733
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
> @@ -47,9 +51,11 @@ buildPythonPackage rec {
> [...]
>      cffi
>    ] ++ [
> -    rustPlatform.cargoSetupHook
>      setuptools-rust
> -  ] ++ (with rustPlatform; [ rust.cargo rust.rustc ]);
> +    rustPlatform.cargoSetupHook
> +    rustc
> +    cargo

Can we assert/check in a setup hook this somewhere to make sure this is correct?
