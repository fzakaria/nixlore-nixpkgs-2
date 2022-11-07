From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: updating all-cabal-hashes do not invalidate callHackage
Date: Mon, 07 Nov 2022 17:18:57 +0000
Message-ID: <194753.rc1015697986@nixpkgs.nixlore.dev>
In-Reply-To: <194753@nixpkgs.nixlore.dev>
References: <194753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194753#discussion_r1015697986
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/lib/default.nix b/pkgs/development/haskell-modules/lib/default.nix
> @@ -354,4 +354,32 @@ rec {
>    # same package in the (recursive) dependencies of the package being
>    # built. Will delay failures, if any, to compile time.
>    allowInconsistentDependencies = compose.allowInconsistentDependencies;
> +
> +
> +  # Collect all the cabal2nix derivers (i.e. nix file generated from a call
> +  # to cabal2nix) used in a list of packages and save them as a link farm.

```suggestion
  # to cabal2nix) used in a list of packages and merge them together as one package containing links to all of them.
```
Maybe like that? Not sure
