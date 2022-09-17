From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcsx2 doesn't start from shortcut in GNOME system
Date: Sat, 17 Sep 2022 12:17:13 +0000
Message-ID: <191337.c1250061211@nixpkgs.nixlore.dev>
In-Reply-To: <191337@nixpkgs.nixlore.dev>
References: <191337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191337#issuecomment-1250061211
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be caused by the fact that the desktop file sets `GDK_BACKEND=x11`. https://github.com/PCSX2/pcsx2/commit/8958b2042fc1877617dcdcc335b8a0f082e2ca89
```
Error: Unable to initialize GTK+, is DISPLAY set properly?
```
The problem also occurs on Plasma Wayland, so I guess it happens on Wayland in general. (Didn't test X11 window managers.)
