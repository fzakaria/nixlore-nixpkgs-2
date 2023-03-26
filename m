From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Sun, 26 Mar 2023 16:09:31 +0000
Message-ID: <221229.c1484145273@nixpkgs.nixlore.dev>
In-Reply-To: <221229@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#issuecomment-1484145273
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@euank Thanks for finding this out! The same steps also worked on my machine.

My Qt related environment variables are:
```
$ env | grep QT 
QT_WAYLAND_DISABLE_WINDOWDECORATION=1
QT_QPA_PLATFORM=wayland-egl
QTWEBKIT_PLUGIN_PATH=/home/simon/.nix-profile/lib/mozilla/plugins/:/etc/profiles/per-user/simon/lib/mozilla/plugins/:/nix/var/nix/profiles/default/lib/mozilla/plugins/:/run/current-system/sw/lib/mozilla/plugins/
QT_IM_MODULE=fcitx
QT_PLUGIN_PATH=/home/simon/.nix-profile/lib/qt4/plugins:/home/simon/.nix-profile/lib/kde4/plugins:/etc/profiles/per-user/simon/lib/qt4/plugins:/etc/profiles/per-user/simon/lib/kde4/plugins:/nix/var/nix/profiles/default/lib/qt4/plugins:/nix/var/nix/profiles/default/lib/kde4/plugins:/run/current-system/sw/lib/qt4/plugins:/run/current-system/sw/lib/kde4/plugins
```
When following your procedure, anki started with wayland.

It also worked for me when just setting the plugin path to the qtwayland package:
```
QT_PLUGIN_PATH="$(nix-build --no-out-link '<nixpkgs>' -A qt6.qtwayland)/lib/qt-6/plugins" anki
```
