From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Wed, 01 Feb 2023 22:05:36 +0000
Message-ID: <209870.rc1093779888@nixpkgs.nixlore.dev>
In-Reply-To: <209870.patch.6c209e862e18@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.patch.6c209e862e18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1093779888
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -60,9 +60,16 @@ assert withPgtk -> withGTK3 && !withX && gtk3 != null;
> [...]
>  
> -let emacs = (if withMacport then llvmPackages_6.stdenv else stdenv).mkDerivation (lib.optionalAttrs nativeComp {
> +let
> +  libGccJitLibraryPaths = [
> +    "${lib.getLib libgccjit}/lib/gcc"
> +    "${lib.getLib stdenv.cc.libc}/lib"
> +  ] ++ lib.optionals (stdenv.cc?cc.libgcc) [
> +    "${lib.getLib stdenv.cc.cc.libgcc}/lib"

Would be nice to submit refactor separately from material change here.

AFAIU it would be a 2-liner with a separate discussion if emacs is the right place to encode lower levels of internals of runtime libraries provided by `stdenv`. Maybe it is, `libjccjit` bypasses all of `nixpkgs` wrapper and has to keep layout in sync. But the layout has to be documented and referred here.
