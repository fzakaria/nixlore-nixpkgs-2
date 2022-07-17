From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package does not uninstall completely on gentoo
Date: Sun, 17 Jul 2022 18:13:07 +0000
Message-ID: <181415.c1186583155@nixpkgs.nixlore.dev>
In-Reply-To: <181415@nixpkgs.nixlore.dev>
References: <181415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181415#issuecomment-1186583155
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could it be your `env` has some leftover of qt plugins? Like one of these:

```
$ env|& fgrep -i plug
QTWEBKIT_PLUGIN_PATH=/home/slyfox/.nix-profile/lib/mozilla/plugins/:/etc/profiles/per-user/slyfox/lib/mozilla/plugins/:/nix/var/nix/profiles/default/lib/mozilla/plugins/:/run/current-system/sw/lib/mozilla/plugins/
MOZ_PLUGIN_PATH=/home/slyfox/.nix-profile/lib/mozilla/plugins:/etc/profiles/per-user/slyfox/lib/mozilla/plugins:/nix/var/nix/profiles/default/lib/mozilla/plugins:/run/current-system/sw/lib/mozilla/plugins
QT_PLUGIN_PATH=/home/slyfox/.nix-profile/lib/qt4/plugins:/home/slyfox/.nix-profile/lib/kde4/plugins:/etc/profiles/per-user/slyfox/lib/qt4/plugins:/etc/profiles/per-user/slyfox/lib/kde4/plugins:/nix/var/nix/profiles/default/lib/qt4/plugins:/nix/var/nix/profiles/default/lib/kde4/plugins:/run/current-system/sw/lib/qt4/plugins:/run/current-system/sw/lib/kde4/plugins
```
