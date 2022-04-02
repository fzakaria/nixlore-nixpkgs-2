From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [haskell-updates] ghc: Backport compact unwind support
Date: Sat, 02 Apr 2022 12:25:18 +0000
Message-ID: <166571.rc841070771@nixpkgs.nixlore.dev>
In-Reply-To: <166571.rc841062108@nixpkgs.nixlore.dev>
References: <166571@nixpkgs.nixlore.dev> <166571.rc841062108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166571#discussion_r841070771
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.0.2.nix b/pkgs/development/compilers/ghc/9.0.2.nix
> @@ -182,6 +183,17 @@ stdenv.mkDerivation (rec {
>  
>    outputs = [ "out" "doc" ];
>  
> +  patches = [
> +    # Add flag that fixes C++ exception handling; opt-in. Merged in 9.4 and 9.2.2.
> +    # https://gitlab.haskell.org/ghc/ghc/-/merge_requests/7423

I've addressed that comment in an extra upstream commit, which is not part of the `fetchpatch` below, so no rebuild is required.

This technically leaves the feature undocumented in our build, but I don't expect any significant number of people to use the built documentation in the store, let alone a user who needs to use the feature.
