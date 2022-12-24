From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: remove nixbld users if auto-allocating UIDs
Date: Sat, 24 Dec 2022 16:25:29 +0000
Message-ID: <205933.rc1056848217@nixpkgs.nixlore.dev>
In-Reply-To: <205933.patch.cf5ab0191d85@nixpkgs.nixlore.dev>
References: <205933@nixpkgs.nixlore.dev> <205933.patch.cf5ab0191d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205933#discussion_r1056848217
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

Not sure I like having options depend on `settings` as those are usually only passed to the application rather than used in NixOS config.
