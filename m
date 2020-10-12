From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.cpupower-gui: init at 1.0.0
Date: Mon, 12 Oct 2020 03:25:14 +0000
Message-ID: <100120.rc503019743@nixpkgs.nixlore.dev>
In-Reply-To: <100120.patch.05e0e96c3a8f@nixpkgs.nixlore.dev>
References: <100120@nixpkgs.nixlore.dev> <100120.patch.05e0e96c3a8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100120#discussion_r503019743
X-GitHub-Login: jonringer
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
> +    services.dbus.packages = [ pkgs.linuxPackages.cpupower-gui ];
> +    systemd.packages = [ pkgs.linuxPackages.cpupower-gui ];

shoudl also be changed
```suggestion
    services.dbus.packages = [ config.boot.kernelPackages.cpupower-gui ];
    systemd.packages = [ config.boot.kernelPackages.cpupower-gui ];
```
