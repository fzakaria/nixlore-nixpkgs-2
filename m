From: "babbaj" <babbaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Add mkPostMerge
Date: Thu, 27 Jan 2022 23:38:26 +0000
Message-ID: <157070.rc794089411@nixpkgs.nixlore.dev>
In-Reply-To: <157070.rc794081543@nixpkgs.nixlore.dev>
References: <157070@nixpkgs.nixlore.dev> <157070.rc794081543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157070#discussion_r794089411
X-GitHub-Login: babbaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -708,6 +715,23 @@ rec {
> [...]
>  
> +  # Apply a list of functions starting from the left.
> +  # High priority functions get applied first (mkBefore), low priority functions get applied last (mkAfter) and return the final result.
> +  applyAll = functions: x:
> +    if functions != [] then
> +      applyAll (tail functions) ((head functions) x)
> +    else
> +      x;

I thought it couldn't be done with fold but I guess I was wrong
