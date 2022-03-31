From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [haskell-updates] tests.haskell.ghcjs-eval: check that ghcjs package set evaluates
Date: Thu, 31 Mar 2022 11:45:34 +0000
Message-ID: <166552.rc839512221@nixpkgs.nixlore.dev>
In-Reply-To: <166552.patch.96c6fc473008@nixpkgs.nixlore.dev>
References: <166552@nixpkgs.nixlore.dev> <166552.patch.96c6fc473008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166552#discussion_r839512221
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/haskell/ghcjs-eval/default.nix b/pkgs/test/haskell/ghcjs-eval/default.nix
> @@ -0,0 +1,6 @@
> +# This tests that we at least are able to evaluate a ghcjs-based derivation
> +# to avoid accidental evaluation-related regressions. We can't test actually
> +# building ghcjs, as it exceeds the output limit on Hydra.
> +{ haskell, emptyFile }:
> +
> +builtins.deepSeq haskell.packages.ghcjs.hello.drvPath emptyFile

```suggestion
builtins.seq haskell.packages.ghcjs.hello.drvPath emptyFile
```

This will suffice and has no risk of divergence.
