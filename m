From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: alacritty: startup fails with `Could not create EGL display object`
Date: Tue, 18 May 2021 19:25:55 +0000
Message-ID: <122671.c843471426@nixpkgs.nixlore.dev>
In-Reply-To: <122671@nixpkgs.nixlore.dev>
References: <122671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122671#issuecomment-843471426
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The display manager (login manager) at least in terms of GDM will pick up all the session desktop files in:
- `/usr/share/wayland-sessions/` (for wayland ones)
- `/usr/share/xsessions/` (for xorg ones)

So all you have to do is symlink the session handler. For example for GNOME it will be `gnome-session`. Then you could symlink it as such:
```
ln -s /nix/store/nj3vbgyrg20mrbkk3lb0llx4b7ck2psn-gnome-session-3.38.0-sessions/share/wayland-sessions/gnome.desktop /usr/share/wayland-sessions/
```
