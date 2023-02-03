From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add a simpler explanation of dependencies
Date: Fri, 03 Feb 2023 21:37:48 +0000
Message-ID: <213403.rc1096306049@nixpkgs.nixlore.dev>
In-Reply-To: <213403.rc1096238747@nixpkgs.nixlore.dev>
References: <213403@nixpkgs.nixlore.dev> <213403.rc1096238747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213403#discussion_r1096306049
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -116,6 +116,66 @@ On Linux, `stdenv` also includes the `patchelf` utility.
> [...]
> +- interpreters needed by [`patchShebangs`](#patch-shebangs.sh) for build scripts (with the `--build` flag), which can be the case for e.g. `perl`
> +
> +Add to `buildInputs` dependencies which will end up copied or linked into the final output, and used at runtime:
> +- libraries used by compilers, for example `zlib`,
> +- interpreters needed by [`patchShebangs`](#patch-shebangs.sh) for scripts which are installed, which can be the case for e.g. `perl`
> +- runtime dependencies added with [`makeWrapper`](#fun-makeWrapper)
> +
> +Note that these criteria are not incompatible: if you build a python project that has a build script written in python, python will belong to both `buildInputs` and `nativeBuildInputs`.

we've had a quick look around and `inkscape-with-extensions` adds a python env to both. not sure whether that's a good example though :/
