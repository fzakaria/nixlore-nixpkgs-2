From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: move generateOptparseApplicativeCompletions into pkg sets for cross support
Date: Thu, 06 Oct 2022 22:06:08 +0000
Message-ID: <190536.rc989518666@nixpkgs.nixlore.dev>
In-Reply-To: <190536.rc986907146@nixpkgs.nixlore.dev>
References: <190536@nixpkgs.nixlore.dev> <190536.rc986907146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190536#discussion_r989518666
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/lib/compose.nix b/pkgs/development/haskell-modules/lib/compose.nix
> @@ -453,20 +440,22 @@ rec {
> [...]
> -          pkg: Haskell package that builds the executables
> +    Retained for backwards compatibility.
> +    Use haskell.packages.*.generateOptparseApplicativeCompletions
> +    which is cross aware instead.
>    */
>    generateOptparseApplicativeCompletions = commands: pkg:
> -    pkgs.lib.foldr generateOptparseApplicativeCompletion pkg commands;
> +    lib.warn "haskellLib.generateOptparseApplicativeCompletions is deprecated in favor of haskellPackages.generateOptparseApplicativeCompletions. Please change ${pkg.name} to use the latter and make sure it uses its matching haskell.packages set!"

Side note: The naming of this function is so confusing, it took me like 5 minutes to figure out what it means.
