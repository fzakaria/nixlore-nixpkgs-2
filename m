From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lib.path.difference: init
Date: Fri, 13 Jan 2023 19:26:49 +0000
Message-ID: <209375.rc1069925912@nixpkgs.nixlore.dev>
In-Reply-To: <209375.patch.090b1f1cfbed@nixpkgs.nixlore.dev>
References: <209375@nixpkgs.nixlore.dev> <209375.patch.090b1f1cfbed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209375#discussion_r1069925912
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -92,8 +106,82 @@ let
> [...]
> +
> +      subpaths = listToAttrs (map (dec:
> +        nameValuePair dec.name (joinRelPath (drop commonAncestorLength dec.components))
> +      ) deconstructed);
> +    in
> +    assert assertMsg
> +      (isAttrs paths)
> +      "lib.path.difference: The given argument is of type ${typeOf paths}, but an attribute set was expected";

My earlier comment seems to have disappeared.
Please move this assertion to `commonAncestor`, as `subpaths` should still succeed.
(and add a test for it, but I guess that's implied because there aren't any tests yet)
