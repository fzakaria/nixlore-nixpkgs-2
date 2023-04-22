From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Sat, 22 Apr 2023 12:46:20 +0000
Message-ID: <227420.rc1174410304@nixpkgs.nixlore.dev>
In-Reply-To: <227420.patch.608908ed7a44@nixpkgs.nixlore.dev>
References: <227420@nixpkgs.nixlore.dev> <227420.patch.608908ed7a44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227420#discussion_r1174410304
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lit/default.nix b/pkgs/development/python-modules/lit/default.nix
> @@ -0,0 +1,24 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +}:
> +buildPythonPackage rec {

We should merge this with `pkgs/development/tools/misc/lit/default.nix`.
We should `git mv` the old derivation to `python-modules/lit/` (as you did).
We should `callPackage` it from `python-packages.nix` (as you did).
Then in `all-packages.nix` we should replace `lit = callPackage` with `lit = toPythonApplication python3Packages.lit` (or something like that).
The `python3Packages.lit: 15.0.6 -> 16.0.1` should be a separate commit.


Cf. https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#topythonapplication-function-topythonapplication-function
