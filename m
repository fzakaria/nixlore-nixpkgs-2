From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Run `nixosTests` on darwin
Date: Tue, 04 Oct 2022 22:38:10 +0000
Message-ID: <193336.rc987385662@nixpkgs.nixlore.dev>
In-Reply-To: <193336.patch.dc2894234859@nixpkgs.nixlore.dev>
References: <193336@nixpkgs.nixlore.dev> <193336.patch.dc2894234859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193336#discussion_r987385662
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -28,10 +29,10 @@ let
> [...]
>          # following the `import make-test-python.nix` expression
>          # (if it is a function).
> -        discoverTests (val { inherit system pkgs; })
> +        discoverTests (val { inherit system pkgs hostPkgs; })
>        else val;
>    handleTest = path: args:
> -    discoverTests (import path ({ inherit system pkgs; } // args));
> +    discoverTests (lazyFunction (import path) ({ inherit system pkgs hostPkgs; } // args));

This silently ignores `make-test-python.nix`-based runners that don't pass `hostPkgs` through, which has the effect of running the test on a linux remote builder.
