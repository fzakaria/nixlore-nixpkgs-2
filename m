From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-cryptography: fix cross
Date: Thu, 20 Apr 2023 18:18:38 +0000
Message-ID: <226120.rc1172943085@nixpkgs.nixlore.dev>
In-Reply-To: <226120.rc1166493222@nixpkgs.nixlore.dev>
References: <226120@nixpkgs.nixlore.dev> <226120.rc1166493222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226120#discussion_r1172943085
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

> It would be similar to #211340 but it's not the issue here because those attrs are spliced correctly ... (**because they're not inside a derivation,** read through the issue.)

In other words, it **is** exactly the issue here, but "spliced correctly" has been defined in a way that is totally contrary to peoples' expectations about how this should work, just so this can be declared `NOTABUG`.

I think it is time to admit that the splicing magic was not a good idea.  It misleads people into thinking they know what's going on when they don't.

~Your `passthru` hack is the same kind of thing: sure, it works, but for reasons that 99% of the people reading the code will not understand.  It is a footgun.~ Edit: sorry, I misinterpreted that diff as being a proposed solution rather than an investigatory tool.
