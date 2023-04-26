From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/python: Adds workarounds for building extensions on Darwin
Date: Wed, 26 Apr 2023 07:31:59 +0000
Message-ID: <225937.rc1177460620@nixpkgs.nixlore.dev>
In-Reply-To: <225937.patch.49024fff829d@nixpkgs.nixlore.dev>
References: <225937@nixpkgs.nixlore.dev> <225937.patch.49024fff829d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225937#discussion_r1177460620
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1117,6 +1117,65 @@ with import <nixpkgs> {};
> [...]
> +{ lib, buildPythonPackage, stdenv, ...}:
> +
> +buildPythonPackage rec {
> +
> +  # Include C++ standard library
> +  NIX_CFLAGS_COMPILE = lib.optionals stdenv.isDarwin [
> +    "-I${lib.getDev libcxx}/include/c++/v1"
> +  ];

```suggestion
  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isDarwin "-I${lib.getDev libcxx}/include/c++/v1";
```
