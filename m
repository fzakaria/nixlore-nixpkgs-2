From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] `lib`: Working with nested attrsets of packages
Date: Fri, 09 Jun 2023 21:09:37 +0000
Message-ID: <202517.rc1224780095@nixpkgs.nixlore.dev>
In-Reply-To: <202517.patch.8ef829ffb379@nixpkgs.nixlore.dev>
References: <202517@nixpkgs.nixlore.dev> <202517.patch.8ef829ffb379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202517#discussion_r1224780095
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/derivations.nix b/lib/derivations.nix
> @@ -98,4 +106,71 @@ in
> [...]
> +    evaluate the value of the attribute.
> +    This lack of laziness is a performance risk, so it is best to specify your
> +    packages and package sets in a way that does not require this function.
> +
> +    The `recurseForDerivations` attribute gets removed from the returned tree,
> +    as it does not contain a derivation, or any information that can't be
> +    recovered from `(attrs.type or null) == "derivation"`.
> +  */

```suggestion

    This function probably does not interact well with splicing, so if you are using it on an attrset which is exposed in `top-level.nix`, please verify that cross-compilation still works after doing so.
  */
```
