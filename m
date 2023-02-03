From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add a simpler explanation of dependencies
Date: Fri, 03 Feb 2023 20:13:05 +0000
Message-ID: <213403.rc1096236625@nixpkgs.nixlore.dev>
In-Reply-To: <213403.patch.a89efdfbda29@nixpkgs.nixlore.dev>
References: <213403@nixpkgs.nixlore.dev> <213403.patch.a89efdfbda29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213403#discussion_r1096236625
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -116,6 +116,66 @@ On Linux, `stdenv` also includes the `patchelf` utility.
> [...]
> +A full reference of the many kinds of dependencies needed to cover all possible cases is provided in the next section, but here is a simplified overview of the most common kinds. It should cover usual cases.
> +
> +Add to `nativeBuildInputs` dependencies which are executed during the build:
> +- those which are needed on `$PATH` during the build, for example `cmake` and `pkg-config`
> +- [setup hooks](#ssec-setup-hooks), for example [`makeWrapper`](#fun-makeWrapper)
> +- interpreters needed by [`patchShebangs`](#patch-shebangs.sh) for build scripts (with the `--build` flag), which can be the case for e.g. `perl`
> +
> +Add to `buildInputs` dependencies which will end up copied or linked into the final output, and used at runtime:

```suggestion
Add dependencies to `buildInputs` if they will end up copied or linked into the final output or otherwise used at runtime:
```
