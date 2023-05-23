From: "tomaskala" <tomaskala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/self-deploy: set after to requires, type to oneshot and remove wantedBy
Date: Tue, 23 May 2023 12:40:42 +0000
Message-ID: <233423.rc1202256036@nixpkgs.nixlore.dev>
In-Reply-To: <233423.rc1200698533@nixpkgs.nixlore.dev>
References: <233423@nixpkgs.nixlore.dev> <233423.rc1200698533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233423#discussion_r1202256036
X-GitHub-Login: tomaskala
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

I'll make the service `oneshot` and remove the `wantedBy` option, since it will be started once its timer fires. This should resolve the potential restart loop upon system boot.

I also think that it's fine to leave the `after` and `requires` options in place, since it won't affect normal startup, but fixes the edge case of the timer firing soon after system startup.
