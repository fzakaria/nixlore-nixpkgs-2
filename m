From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: move generateOptparseApplicativeCompletions into pkg sets for cross support
Date: Tue, 04 Oct 2022 14:00:58 +0000
Message-ID: <190536.rc986907146@nixpkgs.nixlore.dev>
In-Reply-To: <190536.patch.68df602a246b@nixpkgs.nixlore.dev>
References: <190536@nixpkgs.nixlore.dev> <190536.patch.68df602a246b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190536#discussion_r986907146
X-GitHub-Login: roberth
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

```suggestion
    lib.warnIf (lib.isInOldestRelease 2211) "haskellLib.generateOptparseApplicativeCompletions is deprecated in favor of haskellPackages.generateOptparseApplicativeCompletions. Please change ${pkg.name} to use the latter and make sure it uses its matching haskell.packages set!"
```

We should give third-party projects a bit of time before warning, so that they aren't asked to apply the change before all supported Nixpkgs releases support the new method.
