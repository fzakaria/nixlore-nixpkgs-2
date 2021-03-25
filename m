From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hledger-web: add stateDir, use own user, fix ExecStart
Date: Thu, 25 Mar 2021 07:56:53 +0000
Message-ID: <116107.rc601165794@nixpkgs.nixlore.dev>
In-Reply-To: <116107.patch.55c7cb3d3124@nixpkgs.nixlore.dev>
References: <116107@nixpkgs.nixlore.dev> <116107.patch.55c7cb3d3124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116107#discussion_r601165794
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hledger-web.nix b/nixos/modules/services/web-apps/hledger-web.nix
> @@ -26,19 +26,46 @@ in {
> [...]
> +        directory exists with appropriate ownership and permissions.
>        '';
>      };
>  
>      journalFile = mkOption {
> -      type = types.path;
> -      example = "/home/hledger/.hledger.journal";
> +      type = types.str;

Reading the documentation of hledger-web again, I've seen that you can define multiple journal files using -f [hledger-web documentation](https://hledger.org/hledger-web.html#files). We can consider making this a listof strings [types.nix](https://github.com/NixOS/nixpkgs/blob/master/lib/types.nix)
