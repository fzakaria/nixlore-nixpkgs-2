From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/doc: dedocbookify
Date: Wed, 14 Jun 2023 21:25:30 +0000
Message-ID: <237557.rc1230186261@nixpkgs.nixlore.dev>
In-Reply-To: <237557.rc1228791568@nixpkgs.nixlore.dev>
References: <237557@nixpkgs.nixlore.dev> <237557.rc1228791568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237557#discussion_r1230186261
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1146,14 +1141,11 @@ let
> [...]
> -    use = id;
> -    markdown = true;
> -  };
> +  /* Transitional version of mkAliasOptionModule that uses MD docs.
> +
> +     This function is no longer necessary and merely an alias of `mkAliasOptionModule`.
> +  */
> +  mkAliasOptionModuleMD = mkAliasOptionModule;

> This changes no functionality anywhere, doesn't introduce any deprecation warnings, and makes it pretty obvious that we can remove `mkAliasOptionModuleMD` ASAP.

this does turn backports of newly aliased options into a trap though because 23.05 uses a different language to render the non-MD variant text, potentially causing the docs build on 23.05 to fail as a result. the manual isn't checked by CI on stable branches, so this has the potential to create channel blockers. refactoring shouldn't come with that risk.



> I think something must've been lost in translation, because my latest comment had nothing to do with deprecation.

yes, but the point is that deprecation is a ways out still. worrying about how it might go now may not be the wisest use of resources, especially if the changes aren't even finalized yet.
