From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Sun, 04 Apr 2021 19:57:40 +0000
Message-ID: <117881.rc606847022@nixpkgs.nixlore.dev>
In-Reply-To: <117881.patch.75a93dfecc6c@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev> <117881.patch.75a93dfecc6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#discussion_r606847022
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.0.nix b/pkgs/development/compilers/julia/1.0.nix
> @@ -88,11 +88,6 @@ stdenv.mkDerivation rec {
>    ;
>  
>    patches = [
> -    # Julia recompiles a precompiled file if the mtime stored *in* the
> -    # .ji file differs from the mtime of the .ji file.  This
> -    # doesn't work in Nix because Nix changes the mtime of files in
> -    # the Nix store to 1. So patch Julia to accept mtimes of 1.
> -    ./allow_nix_mtime.patch

Has something changed in Julia such that precompilation semantics have shifted? I mean it seems that this patch was necessary at some point in time. I just don't understand what has changed such that it would no longer be necessary now?
