From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lib.path.difference: init
Date: Sun, 08 Jan 2023 14:06:41 +0000
Message-ID: <209375.rc1064148875@nixpkgs.nixlore.dev>
In-Reply-To: <209375.patch.090b1f1cfbed@nixpkgs.nixlore.dev>
References: <209375@nixpkgs.nixlore.dev> <209375.patch.090b1f1cfbed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209375#discussion_r1064148875
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -92,8 +106,81 @@ let
> [...]
> +      ) deconstructed);
> +    in
> +    assert assertMsg
> +      (isAttrs paths)
> +      "lib.path.difference: The given argument is of type ${typeOf paths}, but an attribute set was expected";
> +    assert assertMsg
> +      (paths != {})
> +      "lib.path.difference: An empty attribute set was given, but was expecting a non-empty attribute set";

In this case, we can return `{ commonAncestor = throw ...; subpaths = { }; }`. This may simplify some callers, e.g. those of the form `mapAttrs (k: v: f k v commonAncestor) subpaths`.
