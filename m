From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon: disable gnome ssh agent when gpg-agent is used for SSH
Date: Sun, 25 Oct 2020 02:06:45 +0000
Message-ID: <101616.c716081907@nixpkgs.nixlore.dev>
In-Reply-To: <101616@nixpkgs.nixlore.dev>
References: <101616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101616#issuecomment-716081907
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, that’s different. There used to be a crazy hack in `gnome-session` that just set `SSH_AUTH_SOCK`, unless this special variable you are probably referring to was set. This crazy hack was only for Wayland and is long gone, since they implemented stages in `gnome-session`. What I am talking about is not a hack, but actually Elementary explicitly requesting this to happen.

Here are some details:

1. `elementary-session-settings` copies autostart files from somewhere Gnome-related (I am not smart enough to figure our where from exactly). Among those files [is `gnome-keyring-ssh.desktop`](https://github.com/elementary/session-settings/blob/c6e743fd75b773f5d3afb83288494b7b70b18bf0/session/meson.build#L122).
2. Since `elementary-session-settings` is added to `system.path` by the Pantheon NixOS module, its contents get linked to `/run/current-system/sw`, in particular, `/run/current-system/sw/etc/xdg/autostart/pantheon-gnome-keyring-ssh.desktop`.
3. `/run/current-system/sw/etc/xdg` is added to `$XDG_CONFIG_DIRS`, so `gnome-session` checks its `autostart/` directory for `.desktop` files to start and thus it runs `/run/wrappers/bin/gnome-keyring-daemon --start --components=ssh`.
4. This component of Keychain [sets `SSH_AUTH_SOCK`](https://github.com/GNOME/gnome-keyring/blob/6c19deb36ade13d573bd8e861c2ab7e5f09065ee/daemon/ssh-agent/gkd-ssh-agent-service.c#L394) in the context of ~Gnome~Pantheon session.

There are two ways to disable this behaviour: 1. remove this `.desktop` file; 2. shadow it with another file with `Hidden=true` inside.
