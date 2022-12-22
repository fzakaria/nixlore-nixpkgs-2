From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.screed: init at 1.1.1
Date: Thu, 22 Dec 2022 07:46:55 +0000
Message-ID: <205878.rc1055175670@nixpkgs.nixlore.dev>
In-Reply-To: <205878.patch.105c76e711cb@nixpkgs.nixlore.dev>
References: <205878@nixpkgs.nixlore.dev> <205878.patch.105c76e711cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205878#discussion_r1055175670
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/screed/default.nix b/pkgs/development/python-modules/screed/default.nix
> @@ -0,0 +1,43 @@
> +{ lib
> +, fetchPypi
> +, buildPythonPackage
> +, pythonOlder
> +, bz2file
> +, setuptools
> +, setuptools_scm

I think this is supposed to be `setuptools-scm` rather than `setuptools_scm`, here and in `buildInputs`.

```
nixpkgs-review pr 205878
...
error: Function called without required argument "setuptools_scm" at /home/djm/.cache/nixpkgs-review/pr-205878-2/nixpkgs/pkgs/development/python-modules/screed/default.nix:7, did you mean "setuptools-scm"?
nix --experimental-features nix-command --system aarch64-linux eval --json --impure --expr (import /nix/store/j2jxl8bsxnl5m6y09r96x729xv2zjf0w-nixpkgs-review-2.7.0/lib/python3.10/site-packages/nixpkgs_review/nix/evalAttrs.nix { allowAliases = false; attr-json = /tmp/tmpwtsc9u89; }) failed to run, /tmp/tmpwtsc9u89 was stored inspection
https://github.com/NixOS/nixpkgs/pull/205878 failed to build
```

There is an alias in `pkgs/top-level/python-aliases.nix`, which is presumably why `nix-build` works, but everything else is using `setuptools-scm`
