From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Fri, 23 Apr 2021 08:45:02 +0000
Message-ID: <117881.rc619049137@nixpkgs.nixlore.dev>
In-Reply-To: <117881.patch.75a93dfecc6c@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev> <117881.patch.75a93dfecc6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#discussion_r619049137
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.5.nix b/pkgs/development/compilers/julia/1.5.nix
> @@ -33,13 +33,7 @@ stdenv.mkDerivation rec {
> [...]
>    patches = [
> -    ./use-system-utf8proc-julia-1.3.patch
> -
> -    # Julia recompiles a precompiled file if the mtime stored *in* the
> -    # .ji file differs from the mtime of the .ji file.  This
> -    # doesn't work in Nix because Nix changes the mtime of files in
> -    # the Nix store to 1. So patch Julia to accept mtimes of 1.
> -    ./allow_nix_mtime.patch

Why exactly are we dropping it in 1.5 if the plan is just to keep 1.5 as a stop-gap?
