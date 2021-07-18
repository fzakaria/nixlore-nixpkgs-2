From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Sun, 18 Jul 2021 11:22:15 +0000
Message-ID: <130380.c882041337@nixpkgs.nixlore.dev>
In-Reply-To: <130380@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#issuecomment-882041337
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Need some help with `pantheon.switchboard-plug-pantheon-shell` and `pantheon.elementary-settings-daemon`.~~

By running `io.elementary.switchboard` and then click "Destkop", the app will crash with:

```
(.io.elementary.switchboard-wrapped_:80072): GLib-GIO-ERROR **: 19:05:14.917: Settings schema 'io.elementary.settings-daemon.prefers-color-scheme' is not installed
[1]    80072 trace trap (core dumped)  io.elementary.switchboard
```

Found a related issue https://github.com/elementary/switchboard-plug-pantheon-shell/issues/243, and the problem seems to be [elementary/settings-daemon](https://github.com/elementary/settings-daemon). I found [`pkgs/desktops/pantheon/services/elementary-settings-daemon/default.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/pantheon/services/elementary-settings-daemon/default.nix) but it seems to be a patched `gnome-settings-daemon` 3.34.1.

Update: I am pushing a workaround that is to rename the original `pantheon.elementary-settings-daemon` to `gnome.gnome-settings-daemon334` and create another `pantheon.elementary-settings-daemon` package. Things look fine and the problem I mentioned was solved (but I don't know whether it will introduce other bugs or not), please comment here if you have any better ideas to handle this.

Update 2: Upgraded to ~~`gnome.gnome-settings-daemon336`~~ `gnome.gnome-settings-daemon338`.
