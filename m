From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add isMachO helper function
Date: Sun, 15 Aug 2021 02:41:34 +0000
Message-ID: <133808.rc689019196@nixpkgs.nixlore.dev>
In-Reply-To: <133808.rc688830268@nixpkgs.nixlore.dev>
References: <133808@nixpkgs.nixlore.dev> <133808.rc688830268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133808#discussion_r689019196
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -199,6 +199,29 @@ isELF() {
> [...]
> 
> +# Return success if the specified file is a Mach-O object.
> +isMachO() {
> +    local fn="$1"
> +    local fd
> +    local magic
> +    exec {fd}< "$fn"
> +    read -r -n 4 -u "$fd" magic

I can update the PR but how to do it is not my decision. I just ensured to do it the same way as `isELF`, which seems to work just fine, and use the proper magic numbers.

Here are the `isELF` usages:

```
$ rg --sort=path 'isELF '
pkgs/applications/misc/blender/default.nix
152:      isELF "$program" || continue

pkgs/applications/science/machine-learning/sc2-headless/default.nix
43:      isELF "$file" || continue

pkgs/build-support/add-opengl-runpath/setup-hook.sh
24:        if ! isELF "$file"; then continue; fi

pkgs/build-support/setup-hooks/audit-blas.sh
10:        if ! isELF "$i"; then continue; fi

pkgs/build-support/setup-hooks/audit-tmpdir.sh
22:        if isELF "$i"; then

pkgs/build-support/setup-hooks/auto-patchelf.sh
220:      isELF "$file" || continue

pkgs/build-support/setup-hooks/separate-debug-info.sh
19:        if ! isELF "$i"; then continue; fi

pkgs/development/compilers/cudatoolkit/common.nix
189:      if ! isELF "$i"; then continue; fi

pkgs/development/compilers/ghc/8.10.2-binary.nix
290:        if isELF "$p"; then
299:        if isELF "$p"; then

pkgs/development/compilers/ghc/8.6.5-binary.nix
138:      if isELF "$p"; then

pkgs/development/compilers/openjdk/bootstrap.nix
35:      isELF "$elf" || continue

pkgs/development/tools/misc/patchelf/setup-hook.sh
16:        if ! isELF "$i"; then continue; fi
```
