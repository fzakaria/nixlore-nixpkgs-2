From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/top-level: init expression for haskell-updates jobset
Date: Sat, 01 May 2021 21:20:57 +0000
Message-ID: <121407.rc624567404@nixpkgs.nixlore.dev>
In-Reply-To: <121407.patch.233682cf1e5b@nixpkgs.nixlore.dev>
References: <121407@nixpkgs.nixlore.dev> <121407.patch.233682cf1e5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121407#discussion_r624567404
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
> @@ -0,0 +1,189 @@
> [...]
> +      name = "haskell-updates-mergeable";
> +      meta = {
> +        description = "Critical packages and tests for a haskell-updates merge";
> +        maintainers = [ lib.maintainers.sternenseemann ];
> +      };
> +      constituents = accumulateDerivations [
> +        # haskell specific tests
> +        jobs.tests.haskell

What do you think about using the
```
builtins.attrValues {
 inherit (jobs) cabal-install ...;
 inherit (jobs.haskellPackages) cabal-plan ...;
}
```
idiom?
