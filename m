From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [haskell-updates] ghc: Backport compact unwind support
Date: Sat, 02 Apr 2022 10:53:37 +0000
Message-ID: <166571.rc841062108@nixpkgs.nixlore.dev>
In-Reply-To: <166571.patch.76be6eaf29de@nixpkgs.nixlore.dev>
References: <166571@nixpkgs.nixlore.dev> <166571.patch.76be6eaf29de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166571#discussion_r841062108
X-GitHub-Login: sternenseemann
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

I left a comment on the ghc MR w.r.t. documentation, given that it's a full rebuild to update it, can you take a look at that?
