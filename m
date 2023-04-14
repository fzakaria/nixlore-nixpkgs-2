From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-cryptography: fix cross
Date: Fri, 14 Apr 2023 08:34:31 +0000
Message-ID: <226120.rc1166493222@nixpkgs.nixlore.dev>
In-Reply-To: <226120.patch.6df8dea55202@nixpkgs.nixlore.dev>
References: <226120@nixpkgs.nixlore.dev> <226120.patch.6df8dea55202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226120#discussion_r1166493222
X-GitHub-Login: SuperSandro2000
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

I think we used rustPlaform to make sure all the rust things fit together. Can you describe the problem why you have split this?
