From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] lib.modules: Let module declare options directly in bare submodule
Date: Thu, 24 Feb 2022 14:16:30 +0000
Message-ID: <156533.rc813921270@nixpkgs.nixlore.dev>
In-Reply-To: <156533.rc791707955@nixpkgs.nixlore.dev>
References: <156533@nixpkgs.nixlore.dev> <156533.rc791707955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156533#discussion_r813921270
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -594,6 +594,11 @@ rec {
>                else throw "A submoduleWith option is declared multiple times with conflicting shorthandOnlyDefinesConfig values";
>            };
>          };
> +      } // {
> +        # Submodule-typed options get special treatment in order to facilitate
> +        # certain migrations, such as the addition of freeformTypes onto
> +        # existing option trees.
> +        isSubmodule = true;

I agree, but I can't decide this without also deciding what the semantics of, say, `attrsOf` should be when it comes to option merging. It's ok to take small steps. I've added an explanation as an inline comment.

I've removed `isSubmodule` is it wasn't strictly necessary. This way we won't have to remove it when we do generalize this feature.
