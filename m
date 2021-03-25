From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hledger-web: add stateDir, use own user, fix ExecStart
Date: Thu, 25 Mar 2021 11:21:41 +0000
Message-ID: <116107.rc601384887@nixpkgs.nixlore.dev>
In-Reply-To: <116107.rc601165794@nixpkgs.nixlore.dev>
References: <116107@nixpkgs.nixlore.dev> <116107.rc601165794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116107#discussion_r601384887
X-GitHub-Login: erictapen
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

Sounds reasonable, I added another commit that makes the change. Removed the assertion with it, as users will see an error with their configuration anyway.

@marijanp I you think it's good I can squash the commit into the first one.
