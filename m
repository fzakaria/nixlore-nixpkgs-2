From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce `lib.updateManyAttrsByPath`
Date: Sat, 11 Dec 2021 18:02:48 +0000
Message-ID: <147077.rc767178528@nixpkgs.nixlore.dev>
In-Reply-To: <147077.patch.85003ecdbb11@nixpkgs.nixlore.dev>
References: <147077@nixpkgs.nixlore.dev> <147077.patch.85003ecdbb11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147077#discussion_r767178528
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -78,6 +78,87 @@ rec {
> [...]
> +    # path without the prefix length, so that we can reuse the original list
> +    # entries.
> +    # Invariant: lib.length (lib.elemAt updates i).path >= prefixLength
> +    go = prefixLength: updates: input:
> +      let
> +        # Splits updates into ones on this level (split.right)
> +        # and ones on levels further down (split.wrong)
> +        split = partition (el: length el.path == prefixLength) updates;

This is not great if many updates have the same prefix. A `groupBy` based approach may be more efficient in such a case.
