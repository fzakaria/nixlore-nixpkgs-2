From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minipro: init
Date: Sat, 08 Apr 2023 00:44:13 +0000
Message-ID: <223447.rc1161036663@nixpkgs.nixlore.dev>
In-Reply-To: <223447.patch.cc46277bf587@nixpkgs.nixlore.dev>
References: <223447@nixpkgs.nixlore.dev> <223447.patch.cc46277bf587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223447#discussion_r1161036663
X-GitHub-Login: lilyinstarlight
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

Actually, do you think you could add a `meta.maintainers` to this too? I forget we put those in modules now (also I'm sorry I keep nitpicking small things -- one last thing and it should be ready for real this time)
