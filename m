From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: updating all-cabal-hashes do not invalidate callHackage
Date: Sat, 15 Oct 2022 23:41:48 +0000
Message-ID: <194753.rc996366653@nixpkgs.nixlore.dev>
In-Reply-To: <194753.patch.6f5fb11c421c@nixpkgs.nixlore.dev>
References: <194753@nixpkgs.nixlore.dev> <194753.patch.6f5fb11c421c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194753#discussion_r996366653
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -267,4 +267,10 @@ Available as [services.patroni](options.html#opt-services.patroni.enable).
>  
>  - The `nodePackages` package set now defaults to the LTS release in the `nodejs` package again, instead of being pinned to `nodejs-14_x`. Several updates to node2nix have been made for compatibility with newer Node.js and npm versions and a new `postRebuild` hook has been added for packages to perform extra build steps before the npm install step prunes dev dependencies.
>  
> +- `haskellPackage.callHackage` is not always invalidated if `all-cabal-hashes` changes, leading to less rebuild of haskell dependencies.
> +
> +- `haskellPackages.callHackage` and `haskellPackages.callCabal2nix` (and related functions) do not keep anymore a reference to the `cabal2nix` call used to generate them. They will be garbage collected more often.

```suggestion
- `haskellPackages.callHackage` and `haskellPackages.callCabal2nix` (and related functions) no longer keep a reference to the `cabal2nix` call used to generate them. As a result, they will be garbage collected more often.
```
