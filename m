From: "tm-drtina" <tm-drtina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/self-deploy: set after to requires, type to oneshot and remove wantedBy
Date: Tue, 23 May 2023 07:54:44 +0000
Message-ID: <233423.rc1201719265@nixpkgs.nixlore.dev>
In-Reply-To: <233423.rc1200698533@nixpkgs.nixlore.dev>
References: <233423@nixpkgs.nixlore.dev> <233423.rc1200698533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233423#discussion_r1201719265
X-GitHub-Login: tm-drtina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/self-deploy.nix b/nixos/modules/services/system/self-deploy.nix
> @@ -125,13 +125,15 @@ in
> [...]
>        inherit (cfg) startAt;
>  
>        wantedBy = [ "multi-user.target" ];
>  
>        requires = lib.mkIf (!(isPathType cfg.repository)) [ "network-online.target" ];
>  
> +      after = requires;
> +

I think we should still have `requires` and `after` in case the timer would happen around system boot or some network donwtime (if that's how network-online target even works)
