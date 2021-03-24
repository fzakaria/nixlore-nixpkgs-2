From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hledger-web: add stateDir, use own user, fix ExecStart
Date: Wed, 24 Mar 2021 23:48:06 +0000
Message-ID: <116107.rc600947307@nixpkgs.nixlore.dev>
In-Reply-To: <116107.patch.55c7cb3d3124@nixpkgs.nixlore.dev>
References: <116107@nixpkgs.nixlore.dev> <116107.patch.55c7cb3d3124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116107#discussion_r600947307
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hledger-web.nix b/nixos/modules/services/web-apps/hledger-web.nix
> @@ -26,19 +26,46 @@ in {
> [...]
>        '';
>      };
>  
>      journalFile = mkOption {
> -      type = types.path;
> -      example = "/home/hledger/.hledger.journal";
> +      type = types.str;
> +      default = ".hledger.journal";

Somehow this breaking change slipped by me before. You might consider adding a `check` or `assertion` that the value here is a file name and not a path+file name. Release notes wouldn't hurt either...

You could probably do better, but at least checking that the name doesn't start with a forward slash could help :man_shrugging:
