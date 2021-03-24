From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hledger-web: add stateDir, use own user, fix ExecStart
Date: Wed, 24 Mar 2021 14:48:54 +0000
Message-ID: <116107.rc600549875@nixpkgs.nixlore.dev>
In-Reply-To: <116107.rc597253675@nixpkgs.nixlore.dev>
References: <116107@nixpkgs.nixlore.dev> <116107.rc597253675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116107#discussion_r600549875
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hledger-web.nix b/nixos/modules/services/web-apps/hledger-web.nix
> @@ -50,28 +74,60 @@ in {
> [...]
> +    };
> +
>    };
>  
>    config = mkIf cfg.enable {
> -    systemd.services.hledger-web = {
> +
> +    users.extraUsers.hledger = {

Done! Added an `useDefaultShell` though, as the user should be easy to SSH into imho. At least that is my usecase for this module.
