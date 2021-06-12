From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] system76-power: init at 1.1.16
Date: Sat, 12 Jun 2021 17:54:00 +0000
Message-ID: <126656.rc650417782@nixpkgs.nixlore.dev>
In-Reply-To: <126656.patch.04d20258ea89@nixpkgs.nixlore.dev>
References: <126656@nixpkgs.nixlore.dev> <126656.patch.04d20258ea89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126656#discussion_r650417782
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/system-76.nix b/nixos/modules/hardware/system-76.nix
> @@ -34,6 +34,22 @@ let
>        wantedBy = [ "multi-user.target" ];
>      };
>    };
> +
> +  power-pkg = pkgs.system76-power;
> +  powerConfig = mkIf cfg.power-daemon.enable {
> +    services.dbus.packages = [ power-pkg ];

Can we include the package in `environment.systemPackages` as well?  Besides `daemon`, there are subcommands for changing the power profile and these could be useful for to run interactively, or via scripts.  See [main.rs](https://github.com/pop-os/system76-power/blob/master/src/main.rs).
