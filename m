From: "vagnum08" <vagnum08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.cpupower-gui: init at 1.0.0
Date: Fri, 16 Oct 2020 13:21:12 +0000
Message-ID: <100120.rc506411043@nixpkgs.nixlore.dev>
In-Reply-To: <100120.rc506113329@nixpkgs.nixlore.dev>
References: <100120@nixpkgs.nixlore.dev> <100120.rc506113329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100120#discussion_r506411043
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

What is the problem with the first service? This a user service and it can be enabled with `systemctl --user enable cpupower-gui-user.service`. 

It is `oneshot` as when you apply the settings, you don't need to re-apply. Unless something changed the settings, but then you would have to competing things trying to change the settings.

For the second service, it is used for automatic dbus activation. 
D-bus will start the helper when someone tries to connect to them.
By having the `SystemdService` key in `org.rnd2.cpupower_gui.helper.service` `dbus` will use systemd to manage the binary.
```
[D-BUS Service]
Name=org.rnd2.cpupower_gui.helper
Exec=@pkglibdir@/cpupower-gui-helper
User=root
SystemdService=cpupower-gui-helper.service
```
