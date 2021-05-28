From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamemode: init at 1.6.1
Date: Fri, 28 May 2021 12:20:16 +0000
Message-ID: <123433.rc641504905@nixpkgs.nixlore.dev>
In-Reply-To: <123433.rc640595466@nixpkgs.nixlore.dev>
References: <123433@nixpkgs.nixlore.dev> <123433.rc640595466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123433#discussion_r641504905
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gamemode.nix b/nixos/modules/programs/gamemode.nix
> @@ -0,0 +1,90 @@
> [...]
> +          capabilities = "cap_sys_nice+ep";
> +        };
> +      };
> +    };
> +
> +    systemd = {
> +      packages = [ pkgs.gamemode ];
> +      user.services.gamemoded.serviceConfig = {

Oh, thank you! I noticed that the service didn't start until the `gamemoderun` was executed, but I thought that was specific to GameMode. It doesn't break it, but I think it would make sense to match the behaviour of upstream.
