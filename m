From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add a simpler explanation of dependencies
Date: Sat, 04 Feb 2023 19:32:26 +0000
Message-ID: <213403.rc1096577129@nixpkgs.nixlore.dev>
In-Reply-To: <213403.rc1096413649@nixpkgs.nixlore.dev>
References: <213403@nixpkgs.nixlore.dev> <213403.rc1096413649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213403#discussion_r1096577129
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -116,6 +116,66 @@ On Linux, `stdenv` also includes the `patchelf` utility.
> [...]
> +- those which are needed on `$PATH` during the build, for example `cmake` and `pkg-config`
> +- [setup hooks](#ssec-setup-hooks), for example [`makeWrapper`](#fun-makeWrapper)
> +- interpreters needed by [`patchShebangs`](#patch-shebangs.sh) for build scripts (with the `--build` flag), which can be the case for e.g. `perl`
> +
> +Add to `buildInputs` dependencies which will end up copied or linked into the final output, and used at runtime:
> +- libraries used by compilers, for example `zlib`,
> +- interpreters needed by [`patchShebangs`](#patch-shebangs.sh) for scripts which are installed, which can be the case for e.g. `perl`
> +- runtime dependencies added with [`makeWrapper`](#fun-makeWrapper)

what does it change? direct string interpolation bypasses splicing, but I don't think merely adding those to buildInputs fixes that if you still use string interpolation?
