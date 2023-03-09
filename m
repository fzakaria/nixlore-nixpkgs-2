From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Thu, 09 Mar 2023 07:43:46 +0000
Message-ID: <209870.rc1130597152@nixpkgs.nixlore.dev>
In-Reply-To: <209870.rc1093779888@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.rc1093779888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1130597152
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

Sounds good. Let's keep it here.
