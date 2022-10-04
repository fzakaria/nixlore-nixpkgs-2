From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: move generateOptparseApplicativeCompletions into pkg sets for cross support
Date: Tue, 04 Oct 2022 14:01:20 +0000
Message-ID: <190536.rc986907680@nixpkgs.nixlore.dev>
In-Reply-To: <190536.patch.68df602a246b@nixpkgs.nixlore.dev>
References: <190536@nixpkgs.nixlore.dev> <190536.patch.68df602a246b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190536#discussion_r986907680
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/lib/compose.nix b/pkgs/development/haskell-modules/lib/compose.nix
> @@ -453,20 +440,22 @@ rec {
> [...]
> +  /*
> +    Retained for backwards compatibility.
> +    Use haskell.packages.*.generateOptparseApplicativeCompletions
> +    which is cross aware instead.
> +  */
> +  generateOptparseApplicativeCompletion = command: pkg:
> +    lib.warn "haskellLib.generateOptparseApplicativeCompletion is deprecated in favor of haskellPackages.generateOptparseApplicativeCompletions (plural!). Please change ${pkg.name} to use the latter and make sure it uses its matching haskell.packages set!"
> +      (__generateOptparseApplicativeCompletion command pkg);

```suggestion
  generateOptparseApplicativeCompletion = command: pkg:
    lib.warnIf (lib.isInOldestRelease 2211) "haskellLib.generateOptparseApplicativeCompletion is deprecated in favor of haskellPackages.generateOptparseApplicativeCompletions (plural!). Please change ${pkg.name} to use the latter and make sure it uses its matching haskell.packages set!"
      (__generateOptparseApplicativeCompletion command pkg);
```

(same)
