From: "jnetod" <jnetod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.mypy: 0.812 -> 0.910
Date: Fri, 01 Oct 2021 18:48:14 +0000
Message-ID: <130173.rc720470035@nixpkgs.nixlore.dev>
In-Reply-To: <130173.patch.e4580998eff0@nixpkgs.nixlore.dev>
References: <130173@nixpkgs.nixlore.dev> <130173.patch.e4580998eff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130173#discussion_r720470035
X-GitHub-Login: jnetod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mypy/default.nix b/pkgs/development/python-modules/mypy/default.nix
> @@ -29,13 +42,16 @@ buildPythonPackage rec {
> [...]
>    # version is also the default in the wheels on Pypi that include binaries.
> -  # is64bit: unfortunately the build would exhaust all possible memory on i686-linux.
> -  MYPY_USE_MYPYC = stdenv.buildPlatform.is64bit;
> +  MYPY_USE_MYPYC =
> +    # is64bit: unfortunately the build would exhaust all possible memory on i686-linux.
> +    stdenv.buildPlatform.is64bit
> +    # Derivation fails to build since v0.900 if mypyc is enabled.
> +    && lib.strings.versionOlder version "0.900";

```suggestion
    stdenv.buildPlatform.is64bit;
```
