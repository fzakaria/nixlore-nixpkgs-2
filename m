From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minipro: init
Date: Sat, 08 Apr 2023 02:25:59 +0000
Message-ID: <223447.rc1161049363@nixpkgs.nixlore.dev>
In-Reply-To: <223447.rc1161036663@nixpkgs.nixlore.dev>
References: <223447@nixpkgs.nixlore.dev> <223447.rc1161036663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223447#discussion_r1161049363
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/minipro.nix b/nixos/modules/programs/minipro.nix
> @@ -0,0 +1,25 @@
> [...]
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    users.groups.plugdev = { };
> +    environment.systemPackages = [ cfg.package ];
> +    services.udev.packages = [ cfg.package ];
> +  };

I don't mind nitpicks, they help produce better code, after all :)
