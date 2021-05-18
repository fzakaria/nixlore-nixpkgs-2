From: "sableseyler" <sableseyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terra: 1.0.0pre1175_ef6a75f -> 1.0.0-beta3
Date: Tue, 18 May 2021 08:59:37 +0000
Message-ID: <122665.rc634184942@nixpkgs.nixlore.dev>
In-Reply-To: <122665.rc631226293@nixpkgs.nixlore.dev>
References: <122665@nixpkgs.nixlore.dev> <122665.rc631226293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122665#discussion_r634184942
X-GitHub-Login: sableseyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/terra/default.nix b/pkgs/development/compilers/terra/default.nix
> @@ -1,61 +1,65 @@
> [...]
> +, llvmPackages, ncurses, cmake, libxml2
>  }:
>  
>  let
> -  luajitArchive = "LuaJIT-2.0.5.tar.gz";
> +  luajitRev = "9143e86498436892cb4316550be4d45b68a61224";
> +  luajitArchive = "LuaJIT-${luajitRev}.tar.gz";
>    luajitSrc = fetchurl {

The CMake build scripts for Terra are extremely cursed, and have a built-in assumption that they manually download, unpack, and build LuaJIT. My teammates and I are working on correcting that upstream in Terra, but until that is done you're not going to get a deterministic build out of Terra without making Nix do the LuaJIT download on CMake's behalf. 

In short, what this does is deterministically download the exact tarball that Terra's `GetLuaJIT.cmake` expects to acquire, and allow things to proceed normally from there.

There is no way to use `fetchFromGitHub` here without more significant rewriting to the CMake scripts (and that is a long and bloody work in progress).
