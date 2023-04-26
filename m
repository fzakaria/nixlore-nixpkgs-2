From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/python: Adds workarounds for building extensions on Darwin
Date: Wed, 26 Apr 2023 07:34:43 +0000
Message-ID: <225937.rc1177463747@nixpkgs.nixlore.dev>
In-Reply-To: <225937.patch.49024fff829d@nixpkgs.nixlore.dev>
References: <225937@nixpkgs.nixlore.dev> <225937.patch.49024fff829d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225937#discussion_r1177463747
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1117,6 +1117,65 @@ with import <nixpkgs> {};
> [...]
> +`clang` instead of `clang++` to compile C++ extensions (see [unixcompiler.py][
> +cpython_cxx_unix_compiler]), but Nix doesn't include C++ standard libraries in
> +the `clang` wrapper on Darwin. The latter case is because a package may require
> +OS framework libraries. To fix either issue include C++ libraries in the
> +derivation like so:
> +
> +```nix
> +{ lib, buildPythonPackage, stdenv, ...}:

```suggestion
{ lib, stdenv, buildPythonPackage, darwin }:
```
