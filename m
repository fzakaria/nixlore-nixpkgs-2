From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pantheon: manage user session with systemd
Date: Fri, 07 Jan 2022 12:08:31 +0000
Message-ID: <140429.rc780224699@nixpkgs.nixlore.dev>
In-Reply-To: <140429.rc780134906@nixpkgs.nixlore.dev>
References: <140429@nixpkgs.nixlore.dev> <140429.rc780134906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140429#discussion_r780224699
X-GitHub-Login: bobby285271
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

@davidmhewitt Haven't tested this, but I found this in `/etc/systemd/user/gnome-session@gnome.target.d/gnome.session.conf`:

```
[Unit]
# Must be in sync with gnome.session
Wants=org.gnome.SettingsDaemon.A11ySettings.target
Wants=org.gnome.SettingsDaemon.Color.target
Wants=org.gnome.SettingsDaemon.Datetime.target
Wants=org.gnome.SettingsDaemon.Housekeeping.target
Wants=org.gnome.SettingsDaemon.Keyboard.target
Wants=org.gnome.SettingsDaemon.MediaKeys.target
Wants=org.gnome.SettingsDaemon.Power.target
Wants=org.gnome.SettingsDaemon.PrintNotifications.target
Wants=org.gnome.SettingsDaemon.Rfkill.target
Wants=org.gnome.SettingsDaemon.ScreensaverProxy.target
Wants=org.gnome.SettingsDaemon.Sharing.target
Wants=org.gnome.SettingsDaemon.Smartcard.target
Wants=org.gnome.SettingsDaemon.Sound.target
Wants=org.gnome.SettingsDaemon.UsbProtection.target
Wants=org.gnome.SettingsDaemon.Wacom.target
Wants=org.gnome.SettingsDaemon.XSettings.target
```

I thought there should have something similar for `gnome-session@pantheon.target`...
