From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Mon, 05 Apr 2021 09:15:28 +0000
Message-ID: <117881.c813294893@nixpkgs.nixlore.dev>
In-Reply-To: <117881@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#issuecomment-813294893
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun 04 Apr 2021, Samuel Ainsworth wrote:
> 
> > @@ -88,11 +88,6 @@ stdenv.mkDerivation rec {
>    ;
>  
>    patches = [
> -    # Julia recompiles a precompiled file if the mtime stored *in* the
> -    # .ji file differs from the mtime of the .ji file.  This
> -    # doesn't work in Nix because Nix changes the mtime of files in
> -    # the Nix store to 1. So patch Julia to accept mtimes of 1.
> -    ./allow_nix_mtime.patch
> 
> Has something changed in Julia such that precompilation semantics have shifted? I mean it seems that this patch was necessary at some point in time. I just don't understand what has changed such that it would no longer be necessary now?

I am actually not 100% sure, what I do remember is how the coverage of the system image has expanded over time to improve startup speed. However, if you want some evidence that this is superfluous you can inspect the result of the v1.0.5 derivation and see that there are no `.ji` files present apart from three that come from unit tests. The same is true for later versions, but for those there is precisely zero `.ji` files present in the Nix store.

As a general comment, the way I arrived at this “clean” expression was to test my assumptions with every line and try to remove everything that had seemingly no effect after reading the Nixpkgs manual, Julia documentation, and Julia source code; then move to verify it by running the unit tests. It took a lot of time (looking at you LLVM!), but I am reasonably confident that I got it right, although time (and review!) will tell.
