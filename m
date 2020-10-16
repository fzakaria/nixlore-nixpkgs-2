From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.cpupower-gui: init at 1.0.0
Date: Fri, 16 Oct 2020 07:16:37 +0000
Message-ID: <100120.rc506113329@nixpkgs.nixlore.dev>
In-Reply-To: <100120.patch.05e0e96c3a8f@nixpkgs.nixlore.dev>
References: <100120@nixpkgs.nixlore.dev> <100120.patch.05e0e96c3a8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100120#discussion_r506113329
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
> +    services.dbus.packages = [ config.boot.kernelPackages.cpupower-gui ];
> +    systemd.packages = [ config.boot.kernelPackages.cpupower-gui ];

I don't know if this is right, I think we should convert the systemd unit files into their respective services:
```
cat ./results//linuxPackages.cpupower-gui/share/systemd/user/cpupower-gui-user.service
[Unit]
Description=Apply cpupower-gui config at user login

[Service]
Type=oneshot
ExecStart=/usr/bin/cpupower-gui --apply-config

[Install]
WantedBy=graphical-session.target
```
```
$ cat ./results/linuxPackages.cpupower-gui/lib/systemd/system/cpupower-gui-helper.service
[Unit]
Description=cpupower-gui system helper

[Service]
Type=dbus
BusName=org.rnd2.cpupower_gui.helper
ExecStart=/nix/store/babjq2zphc87j70qc97mqvb234lqhldx-cpupower-gui-0.9.1/lib/cpupower-gui/cpupower-gui-helper
```
