From: "davidmhewitt" <davidmhewitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pantheon: manage user session with systemd
Date: Fri, 07 Jan 2022 10:30:53 +0000
Message-ID: <140429.rc780177518@nixpkgs.nixlore.dev>
In-Reply-To: <140429.rc780134906@nixpkgs.nixlore.dev>
References: <140429@nixpkgs.nixlore.dev> <140429.rc780134906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140429#discussion_r780177518
X-GitHub-Login: davidmhewitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/pantheon.nix b/nixos/modules/services/x11/desktop-managers/pantheon.nix
> @@ -168,12 +168,35 @@ in
> [...]
> +        "org.gnome.SettingsDaemon.Smartcard.target"
> +        "org.gnome.SettingsDaemon.Sound.target"
> +        "org.gnome.SettingsDaemon.UsbProtection.target"
> +        "org.gnome.SettingsDaemon.Wacom.target"
> +        "org.gnome.SettingsDaemon.Wwan.target"
> +        "org.gnome.SettingsDaemon.XSettings.target"
> +      ];
> +

It's been a while since I've looked at this, and I don't think I fully understand what you're doing with the nix packaging here, but the way this is supposed to work is that the `gnome-settings-daemon` package installs a set of systemd units and targets that automatically start with `gnome-session` targets.

Since we launch Pantheon with `gnome-session`, all of the GNOME SettingsDaemon plugins should just work without us explicitly having to specify we want them to start, so I don't think there's anything to do "upstream" in elementary here. But please let us know what you find.

Is this potentially an issue where different versions of GNOME components are being used together for some reason?
