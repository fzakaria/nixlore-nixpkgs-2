From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QT_PLUGIN_PATH is broken, Qt6 applications can't find adwaita-qt
Date: Sun, 15 Jan 2023 23:18:31 +0000
Message-ID: <210891.c1383281574@nixpkgs.nixlore.dev>
In-Reply-To: <210891@nixpkgs.nixlore.dev>
References: <210891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210891#issuecomment-1383281574
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this may have worked by accident in Qt5. Because I can't find documentation to confirm that this behavior is intentional, but Qt5 searches for plugins in every `PATH` entry + `../lib/[qt-prefix]/plugins`, but Qt6 only searches directly in entries in `QT_PLUGIN_PATH` (or `QT_QPA_PLATFORM_PLUGIN_PATH`) and does not make up extra search paths based on `PATH`

Therefore since `/run/current-system/sw/bin` is in `PATH`, Qt5 searches `/run/current-system/sw/lib/[qt-5-prefix]/plugins`, even though it isn't specified in `QT_PLUGIN_PATH`

So we should probably be setting `QT_PLUGIN_PATH` for all versions in `nixos/modules/config/qt.nix` regardless, unless that behavior in Qt5 is intentional (even then, explicitly adding it to `QT_PLUGIN_PATH` is clearer)
