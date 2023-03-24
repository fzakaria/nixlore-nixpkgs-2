From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init: lib.{collect',flattenAttrs}
Date: Fri, 24 Mar 2023 11:43:09 +0000
Message-ID: <221608.rc1147472118@nixpkgs.nixlore.dev>
In-Reply-To: <221608.patch.d65b3968a0a1@nixpkgs.nixlore.dev>
References: <221608@nixpkgs.nixlore.dev> <221608.patch.d65b3968a0a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221608#discussion_r1147472118
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -444,6 +444,105 @@ rec {
> [...]
> +  # Given an attribute's path, produce the top-level name in new attribute set.
> +  f:
> +  # The attribute set to recursively flatten.
> +  attrs:
> +    if pred attrs then attrs
> +    else
> +      listToAttrs (map (x: nameValuePair (f x.path) x.value) (collect'
> +        (_: v: pred v || !isAttrs v)

What if the tree only contains the empty path, and the root isn't an attrset?
I think you could come up with this in the tests by thinking more about the possible inputs, besides the desired results.
