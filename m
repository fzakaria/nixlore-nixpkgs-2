From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Wed, 13 Apr 2022 02:40:00 +0000
Message-ID: <161788.c1097492095@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1097492095
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And if so any ideas on what made it work? The only alternatives I can think of is instead of setting the system keyboard, setting GNOME specific keyboard with gsettings, but then would need to figure something out for the rest of the desktop environments as well.

Yeah, I do not think using `setxkbcommon` behind GNOME Settings Daemon’s back will do us any good. Looking at GNOME Control Center source, it does indeed [use `org.gnome.desktop.input-sources` GSettings schema](https://gitlab.gnome.org/GNOME/gnome-control-center/-/blob/88277534a5f5326685f63e89e88c2ccc99413ec1/panels/keyboard/cc-input-list-box.c#L440), so I guess that is the correct way.

That should cover at least GNOME Shell and Pantheon. Cinnamon unfortunately seems to use their own [incompatible fork](https://github.com/linuxmint/cinnamon-settings-daemon/blob/6c5dc5dc21bae9b73c3e1d3cd3dff3586908964f/plugins/keyboard/csd-input-sources-switcher.c#L31).

And I would expect the same for language and other parts of the locale – changing the language on the welcome screen should immediately change the language of GNOME Shell and other open apps. I vaguely remember Ubuntu’s installer doing that. But it was many years ago so I might be mistaken.

Unfortunately, the situation is more complicated here (it is set through [GSettings schemas](https://gitlab.gnome.org/GNOME/gnome-control-center/-/blob/88277534a5f5326685f63e89e88c2ccc99413ec1/panels/region/cc-region-panel.c#L329), [AccountService](https://gitlab.gnome.org/GNOME/gnome-control-center/-/blob/master/panels/region/cc-region-panel.c#L292), [systemd-localed](https://gitlab.gnome.org/GNOME/gnome-control-center/-/blob/88277534a5f5326685f63e89e88c2ccc99413ec1/panels/region/cc-region-panel.c#L263). And it does seem to require logging out for the changes to apply :disappointed: 


```ShellSession
$ gsettings get org.gnome.desktop.input-sources sources 
[('xkb', 'cz+qwerty'), ('ibus', 'mozc-jp'), ('xkb', 'gb')]
$ gsettings get org.gnome.system.locale region 
'en_GB.UTF-8'
```
