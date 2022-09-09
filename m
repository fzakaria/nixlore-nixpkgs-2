From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: move generateOptparseApplicativeCompletions into pkg sets for cross support
Date: Fri, 09 Sep 2022 21:12:17 +0000
Message-ID: <190536.rc967486413@nixpkgs.nixlore.dev>
In-Reply-To: <190536.patch.0e9db81e1eb2@nixpkgs.nixlore.dev>
References: <190536@nixpkgs.nixlore.dev> <190536.patch.0e9db81e1eb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190536#discussion_r967486413
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -597,4 +597,34 @@ in package-set { inherit pkgs lib callPackage; } self // {
> [...]
> +    generateOptparseApplicativeCompletions =
> +      self.callPackage (
> +        { stdenv }:
> +
> +        commands:
> +        pkg:
> +
> +        if stdenv.buildPlatform.canExecute stdenv.buildPlatform

```suggestion
        if stdenv.buildPlatform.canExecute stdenv.hostPlatform
```
buildPlatform can execute buildPlatform
