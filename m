From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/top-level: change extraDependencies from packages to paths
Date: Mon, 12 Jun 2023 11:11:31 +0000
Message-ID: <237259.rc1226490073@nixpkgs.nixlore.dev>
In-Reply-To: <237259.rc1226488431@nixpkgs.nixlore.dev>
References: <237259@nixpkgs.nixlore.dev> <237259.rc1226488431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237259#discussion_r1226490073
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -491,6 +492,14 @@ rec {
>        merge = mergeEqualOption;
>      };
>  
> +    pathInStore = mkOptionType {
> +      name = "pathInStore";
> +      description = "path in the Nix store";
> +      descriptionClass = "noun";
> +      check = x: isStringLike x && lib.hasPrefix builtins.storeDir (toString x);

Actually we probably only want to accept *strict* subdirectories here, so I'll just add a slash.
