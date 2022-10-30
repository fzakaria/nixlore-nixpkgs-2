From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client segfaults at startup
Date: Sun, 30 Oct 2022 21:27:22 +0000
Message-ID: <198535.c1296354790@nixpkgs.nixlore.dev>
In-Reply-To: <198535@nixpkgs.nixlore.dev>
References: <198535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198535#issuecomment-1296354790
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I experienced the same segfault on another machine with similar NixOS 22.05 setup. Here's my terminal session:

```
$ nextcloud
Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
Segmentation fault (core dumped)

$ nix --extra-experimental-features "nix-command flakes" build nixpkgs#nextcloud-client

$ ./result/bin/nextcloud
Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
QApplication: invalid style override 'adwaita' passed, ignoring it.
        Available styles: Windows, Fusion
^C
[...it started fine, I stopped it manually...]

$ nextcloud
Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
^C
[...it started fine, I stopped it manually...]

$ nixos-version
22.05.git.c132d08 (Quokka)
```

So to me it seems running once with nextcloud-client from nixpkgs-unstable really does help. Weird.

This machine was rebooted into its nixos-version just before testing, and I didn't reboot during testing.
