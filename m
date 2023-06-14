From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/doc: dedocbookify
Date: Wed, 14 Jun 2023 13:07:44 +0000
Message-ID: <237557.rc1229592612@nixpkgs.nixlore.dev>
In-Reply-To: <237557.rc1228791568@nixpkgs.nixlore.dev>
References: <237557@nixpkgs.nixlore.dev> <237557.rc1228791568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237557#discussion_r1229592612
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

we can't add loud deprecation warnings to any of these public apis before all supported nixos versions agree on what the documentation language *is*, otherwise we'll risk breaking out-of-tree modules, backports (official in nixpkgs and unofficial by users), and who knows what else. this applies to all functions that are now aliases or no-ops.

refactorings in nixpkgs modules are less critical, but we're not going to do any. out-of-tree modules wouldn't be affected by this, but backports would be, and we're frankly sick of refactoring docs. if you want to see this done you're totally free to open a follow-up pr once this is done, but we won't be doing it.
