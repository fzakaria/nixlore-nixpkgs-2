From: "vagnum08" <vagnum08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.cpupower-gui: init at 1.0.0
Date: Fri, 16 Oct 2020 16:55:25 +0000
Message-ID: <100120.rc506601902@nixpkgs.nixlore.dev>
In-Reply-To: <100120.rc506113329@nixpkgs.nixlore.dev>
References: <100120@nixpkgs.nixlore.dev> <100120.rc506113329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100120#discussion_r506601902
X-GitHub-Login: vagnum08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/cpupower-gui.nix b/nixos/modules/services/desktops/cpupower-gui.nix
> @@ -0,0 +1,23 @@
> [...]
> +      '';
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ config.boot.kernelPackages.cpupower-gui ];
> +    services.dbus.packages = [ config.boot.kernelPackages.cpupower-gui ];
> +    systemd.packages = [ config.boot.kernelPackages.cpupower-gui ];

Thanks for the explanation.
