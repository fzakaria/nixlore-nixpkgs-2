From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamemode: init at 1.6.1
Date: Thu, 27 May 2021 12:57:14 +0000
Message-ID: <123433.rc640597345@nixpkgs.nixlore.dev>
In-Reply-To: <123433.patch.caac437b9b48@nixpkgs.nixlore.dev>
References: <123433@nixpkgs.nixlore.dev> <123433.patch.caac437b9b48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123433#discussion_r640597345
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gamemode.nix b/nixos/modules/programs/gamemode.nix
> @@ -0,0 +1,90 @@
> [...]
> +        };
> +      };
> +    };
> +
> +    systemd = {
> +      packages = [ pkgs.gamemode ];
> +      user.services.gamemoded.serviceConfig = {
> +        Environment = [

nitpick, feel free to ignore because in this case it is arguable that it doesn't add value directly, but I always prefer `systemd.services.environment` instead because it is an attribute set instead of list.

In this specific case I think it would be worth adopting if only to act as another example to people new to NixOS of using `.environment` over `.systemConfig.Environment`.

Again, feel free to disregard this comment though.
