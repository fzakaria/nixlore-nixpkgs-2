From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pantheon: manage user session with systemd
Date: Fri, 07 Jan 2022 12:21:05 +0000
Message-ID: <140429.rc780230300@nixpkgs.nixlore.dev>
In-Reply-To: <140429.patch.a4bca9aaef02@nixpkgs.nixlore.dev>
References: <140429@nixpkgs.nixlore.dev> <140429.patch.a4bca9aaef02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140429#discussion_r780230300
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/pantheon.nix b/nixos/modules/services/x11/desktop-managers/pantheon.nix
> @@ -168,12 +168,35 @@ in
> [...]
> +        "org.gnome.SettingsDaemon.ScreensaverProxy.target"
> +        "org.gnome.SettingsDaemon.Sharing.target"
> +        "org.gnome.SettingsDaemon.Smartcard.target"
> +        "org.gnome.SettingsDaemon.Sound.target"
> +        "org.gnome.SettingsDaemon.UsbProtection.target"
> +        "org.gnome.SettingsDaemon.Wacom.target"
> +        "org.gnome.SettingsDaemon.Wwan.target"
> +        "org.gnome.SettingsDaemon.XSettings.target"

Ooops `org.gnome.SettingsDaemon.Wwan.target` is not in `/etc/systemd/user/gnome-session@gnome.target.d/gnome.session.conf`...

And seems that `systemd.packages` isn't picking `.wants` directories...
