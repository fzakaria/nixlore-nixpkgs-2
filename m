From: "vagnum08" <vagnum08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.cpupower-gui: init at 1.0.0
Date: Fri, 16 Oct 2020 14:38:59 +0000
Message-ID: <100120.rc506495496@nixpkgs.nixlore.dev>
In-Reply-To: <100120.rc506113329@nixpkgs.nixlore.dev>
References: <100120@nixpkgs.nixlore.dev> <100120.rc506113329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100120#discussion_r506495496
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

Does it become something like `/nix/store/babjq2zphc87j70qc97mqvb234lqhldx-cpupower-gui-0.9.1/bin`.

If I change the service upstream to 
```
[Unit]
Description=Apply cpupower-gui config at user login

[Service]
Type=oneshot
ExecStart=@pkgbindir@/cpupower-gui --apply-config

[Install]
WantedBy=graphical-session.target
```
where `@pkgbindir@` is the path `prefix`/`bindir`  using meson's prefix/bindir variables. Will it work?
