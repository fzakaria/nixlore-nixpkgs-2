From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: remove nixbld users if auto-allocating UIDs
Date: Sun, 25 Dec 2022 08:56:51 +0000
Message-ID: <205933.rc1056920801@nixpkgs.nixlore.dev>
In-Reply-To: <205933.rc1056848217@nixpkgs.nixlore.dev>
References: <205933@nixpkgs.nixlore.dev> <205933.rc1056848217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205933#discussion_r1056920801
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -792,7 +792,10 @@ in
>          fi
>        '';
>  
> -    nix.nrBuildUsers = mkDefault (max 32 (if cfg.settings.max-jobs == "auto" then 0 else cfg.settings.max-jobs));
> +    nix.nrBuildUsers = mkDefault (
> +      if cfg.settings.auto-allocate-uids or false then 0

I don't see anything regarding modules depending on certain settings in that section.

From my view, `settings` is supposed to be converted into a string or file in a generic way; handling every attribute the same. It just lends itself better for that purpose than a collection of strings and I fully agree with the RFC on that.  
I've never seen a module depend on one particular setting however which is why I thought it was notable.
