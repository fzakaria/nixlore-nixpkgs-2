From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] lib.modules: Let module declare options directly in bare submodule
Date: Tue, 25 Jan 2022 13:26:59 +0000
Message-ID: <156533.rc791707955@nixpkgs.nixlore.dev>
In-Reply-To: <156533.patch.20506699226b@nixpkgs.nixlore.dev>
References: <156533@nixpkgs.nixlore.dev> <156533.patch.20506699226b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156533#discussion_r791707955
X-GitHub-Login: ncfavier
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

I think for further extensibility it would make sense to abstract this into a function, so that e.g. `listOf` can define its own logic for things like `foo."*".bar`. This would replace `optionTreeToOption` (or perhaps `map optionTreeToOption`) in `lib/modules`.
