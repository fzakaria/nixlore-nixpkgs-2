From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.github: Loosen version bounds at 0.26
Date: Sat, 27 Mar 2021 23:50:23 +0000
Message-ID: <117853.rc602806655@nixpkgs.nixlore.dev>
In-Reply-To: <117853.patch.d97d5ddd2432@nixpkgs.nixlore.dev>
References: <117853@nixpkgs.nixlore.dev> <117853.patch.d97d5ddd2432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117853#discussion_r602806655
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1679,4 +1679,9 @@ self: super: {
>    # Issue reported upstream, no bug tracker url yet.
>    darcs = doJailbreak super.darcs;
>  
> +  github = appendPatch super.github (pkgs.fetchpatch {

Could you also add a comment above describing why this patch was added and when it can be removed (presumably at the next release if it was picked from github's master branch).

This helps with cleaning up unnecessary overrides.
