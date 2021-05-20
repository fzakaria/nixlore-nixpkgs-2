From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: phosh: Night Light feature doesn't work
Date: Thu, 20 May 2021 11:29:04 +0000
Message-ID: <123772.c845005628@nixpkgs.nixlore.dev>
In-Reply-To: <123772@nixpkgs.nixlore.dev>
References: <123772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123772#issuecomment-845005628
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Warning trace:

https://gitlab.gnome.org/GNOME/gnome-settings-daemon/-/blob/b23408d1cffd2ab07cb22fcf797137c41ef6f3af/plugins/color/gsd-color-state.c#L1060-1062
https://gitlab.gnome.org/GNOME/gnome-settings-daemon/-/blob/b23408d1cffd2ab07cb22fcf797137c41ef6f3af/plugins/color/gsd-color-state.c#L108-115
https://gitlab.gnome.org/GNOME/gnome-desktop/-/blob/106a729c3f98b8ee56823a0a49fa8504f78dd355/libgnome-desktop/gnome-rr.c#L1519

Looks like it just accesses a member of `GnomeRROutput` so we would probably need to look at where it is created.

Would be nice to get some more debug info but since it is not started as a systemd service, we cannot just use:

```nix
  systemd.user.services."org.gnome.SettingsDaemon.Color".serviceConfig.Environment = [
    "G_MESSAGES_DEBUG=all"
    # "G_DEBUG=fatal_warnings"
  ];
```
