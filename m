From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/doc: dedocbookify
Date: Tue, 13 Jun 2023 23:22:04 +0000
Message-ID: <237557.rc1228798331@nixpkgs.nixlore.dev>
In-Reply-To: <237557.rc1228791568@nixpkgs.nixlore.dev>
References: <237557@nixpkgs.nixlore.dev> <237557.rc1228791568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237557#discussion_r1228798331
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

that would be a bit too soon. deprecating those would require *another* round through the entire modules tree to remove them again, or folks would get unhelpful deprecation warnings they cannot act upon. once that's done we can deprecate them.
