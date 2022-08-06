From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Sat, 06 Aug 2022 18:51:11 +0000
Message-ID: <177578.rc939561261@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc935030334@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc935030334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r939561261
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/mono/make-deps.nix b/pkgs/development/tools/godot/mono/make-deps.nix
> @@ -0,0 +1,75 @@
> +{ godot-mono
> +, lib
> +, nuget-to-nix
> +, path
> +, stdenv
> +}:
> +
> +# This script generates deps.nix in your current directory. To use it, simply do:

I don't think I can use a nix-shell shebang.  All examples I can find of this use the `-p` flag to pull in explicit dependencies, for instance:
```sh
#!/usr/bin/env nix-shell
#!nix-shell -I nixpkgs=../../../../../ -i bash -p nix wget prefetch-yarn-deps nix-prefetch-github
```
However, for the godot mono make-deps script, it needs to be able to explicitly run a few phases (unpack, patch, and configure) of the godot-mono derivation, followed by some additional steps.  To get these phases, I need to use the `-A` flag of nix-shell instead, to pull in the build environment of a derivation.  Unfortunately, it doesn't look like it's possible to make a nix-shell shebang using -A.  This (and some other variations I tried) doesn't work:
```sh
#!/usr/bin/env nix-shell
#!nix-shell ../../../../../ -A godot-mono.make-deps
set -e
outdir="$(pwd)"
wrkdir="$(mktemp -d)"
pushd "$wrkdir" > /dev/null
  unpackPhase
  cd source
  patchPhase
  configurePhase

  # Without RestorePackagesPath set, it restores packages to a temp directory. Specifying
  # a path ensures we have a place to run nuget-to-nix.
  nugetRestore() { dotnet msbuild -t:Restore -p:RestorePackagesPath=nugetPackages $1; }

  nugetRestore modules/mono/glue/GodotSharp/GodotSharp.sln
  nugetRestore modules/mono/editor/GodotTools/GodotTools.sln

  nuget-to-nix nugetPackages > "$outdir"/deps.nix
popd > /dev/null
rm -rf "$wrkdir"
```
So I think the best I can do is keep the bulk of the logic inside a makeDeps phase within make-deps.nix, but then just have a make-deps.sh containing:
```sh
#!/usr/bin/env bash
nix-shell ../../../../../ -A godot-mono.make-deps --run 'eval "$makeDeps"'
```
