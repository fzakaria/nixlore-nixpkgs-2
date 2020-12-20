From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Clean up how linux and gcc config is specified
Date: Sun, 20 Dec 2020 09:03:09 +0000
Message-ID: <107214.rc546346623@nixpkgs.nixlore.dev>
In-Reply-To: <107214.patch.892998961458@nixpkgs.nixlore.dev>
References: <107214@nixpkgs.nixlore.dev> <107214.patch.892998961458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107214#discussion_r546346623
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
> @@ -1,58 +1,185 @@
> [...]
> +      # Build whatever possible as a module, if not stated in the extra config.
> +      autoModules = true;
> +      target = "bzImage";
> +    };
>    };
>  
> -  pc64 = pcBase // { kernelArch = "x86_64"; };
> +  pc64 = pcBase // {

is `recursiveUpdate` not available here?
