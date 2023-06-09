From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] `lib`: Working with nested attrsets of packages
Date: Fri, 09 Jun 2023 21:11:22 +0000
Message-ID: <202517.rc1224781432@nixpkgs.nixlore.dev>
In-Reply-To: <202517.patch.8ef829ffb379@nixpkgs.nixlore.dev>
References: <202517@nixpkgs.nixlore.dev> <202517.patch.8ef829ffb379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202517#discussion_r1224781432
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/derivations.nix b/lib/derivations.nix
> @@ -98,4 +106,71 @@ in
> [...]
> +
> +  /*
> +    getDerivationsChildStrict :: attrs -> (let tree = either package (attrsOf tree); in tree)
> +
> +    NOTE: This function evaluates too much and should usually be avoided.
> +
> +    Traverses a potentially nested attribute set of derivations and
> +    non-derivations in approximately the way `nix-build` would.

```suggestion
    non-derivations in approximately the way `nix-build` would, removing all non-derivation leaves.
```
