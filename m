From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashrom: Install udev-rules file
Date: Tue, 29 Jun 2021 03:17:47 +0000
Message-ID: <128205.rc660250571@nixpkgs.nixlore.dev>
In-Reply-To: <128205.patch.b7a2309786b7@nixpkgs.nixlore.dev>
References: <128205@nixpkgs.nixlore.dev> <128205.patch.b7a2309786b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128205#discussion_r660250571
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/flashrom.nix b/nixos/modules/programs/flashrom.nix
> @@ -0,0 +1,25 @@
> [...]
> +      '';
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    services.udev.packages = [ pkgs.flashrom ];
> +    environment.systemPackages = [ pkgs.flashrom ];
> +    users.groups.plugdev = { };

Wondering why we wouldn't substitute this for a `flashrom` group. That would be more granular in any case.
