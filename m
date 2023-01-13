From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lib.path.difference: init
Date: Fri, 13 Jan 2023 19:29:03 +0000
Message-ID: <209375.rc1069928948@nixpkgs.nixlore.dev>
In-Reply-To: <209375.rc1069925912@nixpkgs.nixlore.dev>
References: <209375@nixpkgs.nixlore.dev> <209375.rc1069925912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209375#discussion_r1069928948
X-GitHub-Login: infinisil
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

I moved the check that `paths` can't be empty to `commonAncestor`, but I don't think the check for `paths` not even being an attribute set should be moved. That's clearly a caller mistake.
