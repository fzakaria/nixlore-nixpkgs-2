From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamemode: init at 1.6.1
Date: Thu, 27 May 2021 12:54:59 +0000
Message-ID: <123433.rc640595466@nixpkgs.nixlore.dev>
In-Reply-To: <123433.patch.caac437b9b48@nixpkgs.nixlore.dev>
References: <123433@nixpkgs.nixlore.dev> <123433.patch.caac437b9b48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123433#discussion_r640595466
X-GitHub-Login: aanderse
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

Please see https://github.com/NixOS/nixpkgs/issues/81138. Specifically, you'll need to add `wantedBy = [ "default.target" ];`, as per [upstream](https://github.com/FeralInteractive/gamemode/blob/4000a32584a9eb3964813b8fdbb279be7beb24cc/data/gamemoded.service.in#L11).
