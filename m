From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Launch GameScope/Steam session from Display Manager
Date: Thu, 29 Dec 2022 04:37:11 +0000
Message-ID: <187507.rc1058723601@nixpkgs.nixlore.dev>
In-Reply-To: <187507.rc1050863687@nixpkgs.nixlore.dev>
References: <187507@nixpkgs.nixlore.dev> <187507.rc1050863687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187507#discussion_r1058723601
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -4,52 +4,114 @@ with lib;
> [...]
> +        owner = "root";
> +        group = "root";
> +        source = "${pkgs.bubblewrap}/bin/bwrap";
> +        setuid = true;
> +      };
> +    };
> +
> +    programs.gamescope.enable = mkIf cfg.gamescopeSession.enable true;

yeah you are right, I must not have been thinking correctly :sweat_smile:
