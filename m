From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyeffects: init module
Date: Sun, 06 Feb 2022 23:49:23 +0000
Message-ID: <158321.rc800250976@nixpkgs.nixlore.dev>
In-Reply-To: <158321.rc800223019@nixpkgs.nixlore.dev>
References: <158321@nixpkgs.nixlore.dev> <158321.rc800223019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158321#discussion_r800250976
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/easyeffects.nix b/nixos/modules/services/desktops/pipewire/easyeffects.nix
> @@ -0,0 +1,45 @@
> [...]
> +      {
> +        assertion = config.services.pipewire.enable && !config.hardware.pulseaudio.enable;
> +        message = "Easyeffects requires Pipewire to be enabled and is not compatible with PulseAudio.";
> +      }
> +    ];
> +
> +    environment.systemPackages = [ cfg.package ];
> +    systemd.packages = [ cfg.package ];

D-Bus services would not be picked up by `services.dbus.packages`. And they are already picked  by `environment.systemPackages`. As I understand it, the point of this module is to have EasyEffects autostart, which can be easily achieved by enabling autostart in settings, which will create the following file in `~/.config/autostart/easyeffects-service.desktop`:

```ini
[Desktop Entry]
Name=EasyEffects
Comment=EasyEffects Service
Exec=easyeffects --gapplication-service
Icon=easyeffects
StartupNotify=false
Terminal=false
Type=Application
```
