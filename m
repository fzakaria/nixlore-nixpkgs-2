From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblapack: disable failing tests on darwin
Date: Wed, 17 Mar 2021 04:55:38 +0000
Message-ID: <116579.rc595712621@nixpkgs.nixlore.dev>
In-Reply-To: <116579.rc595709448@nixpkgs.nixlore.dev>
References: <116579@nixpkgs.nixlore.dev> <116579.rc595709448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116579#discussion_r595712621
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/liblapack/default.nix b/pkgs/development/libraries/science/math/liblapack/default.nix
> @@ -33,6 +36,26 @@ stdenv.mkDerivation {
> [...]
> +  #
> +  # Upstream issue to track:
> +  # * https://github.com/Reference-LAPACK/lapack/issues/440
> +  ctestArgs = lib.optionalString (stdenv.isDarwin && stdenv.isAarch64) "-E '^(CBLAS-(x[sdcz]cblat[23]))$'";
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    ctest ${ctestArgs}

This doesn't seem to work, with `set -x` I see:

```
running tests
++ runHook preCheck
++ local hookName=preCheck
++ shift
++ local 'hooksSlice=preCheckHooks[@]'
++ local hook
++ for hook in "_callImplicitHook 0 $hookName" ${!hooksSlice+"${!hooksSlice}"}
++ _eval '_callImplicitHook 0 preCheck'
++ declare -F '_callImplicitHook 0 preCheck'
++ eval '_callImplicitHook 0 preCheck'
+++ _callImplicitHook 0 preCheck
+++ local def=0
+++ local hookName=preCheck
+++ declare -F preCheck
+++ type -p preCheck
+++ '[' -n '' ']'
+++ return 0
++ return 0
++ ctest -E
```
