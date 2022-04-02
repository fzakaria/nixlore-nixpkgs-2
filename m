From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.leveldb-haskell: fix build
Date: Sat, 02 Apr 2022 11:46:41 +0000
Message-ID: <166892.rc841067070@nixpkgs.nixlore.dev>
In-Reply-To: <166892.rc841062296@nixpkgs.nixlore.dev>
References: <166892@nixpkgs.nixlore.dev> <166892.rc841062296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166892#discussion_r841067070
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -23,6 +23,12 @@ self: super: {
>    # There are numerical tests on random data, that may fail occasionally
>    lapack = dontCheck super.lapack;
>  
> +  # fix tests failure for base≥4.15
> +  leveldb-haskell = appendPatch (fetchpatch {
> +    url = "https://github.com/kim/leveldb-haskell/pull/41.patch";

Uhm, it's true but also hides the fact the patch comes from a pull request. 
I put the link in the comment.
