From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/doc: dedocbookify
Date: Wed, 14 Jun 2023 01:48:41 +0000
Message-ID: <237557.rc1228879569@nixpkgs.nixlore.dev>
In-Reply-To: <237557.rc1228791568@nixpkgs.nixlore.dev>
References: <237557@nixpkgs.nixlore.dev> <237557.rc1228791568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237557#discussion_r1228879569
X-GitHub-Login: l0b0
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

> keeping the alias doesn't hurt while we're not sure whether it's used anywhere else

I wasn't suggesting removing the alias in this PR, just calling `mkAliasOptionModule` instead of `mkAliasOptionModuleMD` everywhere. This would mean no actual changes in functionality, while making sure `mkAliasOptionModuleMD` only shows up in one place, meaning it's easy to deprecate later.
