From: "sochotnicky" <sochotnicky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tremotesf: init at 2.4.0
Date: Sat, 20 May 2023 08:30:49 +0000
Message-ID: <232488.c1555862526@nixpkgs.nixlore.dev>
In-Reply-To: <232488@nixpkgs.nixlore.dev>
References: <232488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232488#issuecomment-1555862526
X-GitHub-Login: sochotnicky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry I forgot that you want to add a desktopItem. For examples grep through nixpkgs. Will have to check if the tests still run, I was quite sure they would.

Regarding the desktop item: Is that really needed? As far as I can tell cmake already installs desktop file provided in the package:
```
$ find /nix/store/qyzba1brkjh4fcvqy724chl83f61qw32-tremotesf-2.3.0
/nix/store/qyzba1brkjh4fcvqy724chl83f61qw32-tremotesf-2.3.0
/nix/store/qyzba1brkjh4fcvqy724chl83f61qw32-tremotesf-2.3.0/share
/nix/store/qyzba1brkjh4fcvqy724chl83f61qw32-tremotesf-2.3.0/share/icons
/nix/store/qyzba1brkjh4fcvqy724chl83f61qw32-tremotesf-2.3.0/share/icons/hicolor
/nix/store/qyzba1brkjh4fcvqy724chl83f61qw32-tremotesf-2.3.0/share/icons/hicolor/32x32
/nix/store/qyzba1brkjh4fcvqy724chl83f61qw32-tremotesf-2.3.0/share/icons/hicolor/32x32/apps
/nix/store/qyzba1brkjh4fcvqy724chl83f61qw32-tremotesf-2.3.0/share/icons/hicolor/32x32/apps/org.equeim.Tremotesf.png
/nix/store/qyzba1brkjh4fcvqy724chl83f61qw32-tremotesf-2.3.0/share/icons/hicolor/16x16
/nix/store/qyzba1brkjh4fcvqy724chl83f61qw32-tremotesf-2.3.0/share/icons/hicolor/16x16/apps
/nix/store/qyzba1brkjh4fcvqy724chl83f61qw32-tremotesf-2.3.0/share/icons/hicolor/16x16/apps/org.equeim.Tremotesf.png
/nix/store/qyzba1brkjh4fcvqy724chl83f61qw32-tremotesf-2.3.0/share/icons/hicolor/256x256
/nix/store/qyzba1brkjh4fcvqy724chl83f61qw32-tremotesf-2.3.0/share/icons/hicolor/256x256/apps
/nix/store/qyzba1brkjh4fcvqy724chl83f61qw32-tremotesf-2.3.0/share/icons/hicolor/256x256/apps/org.equeim.Tremotesf.png
/nix/store/qyzba1brkjh4fcvqy724chl83f61qw32-tremotesf-2.3.0/share/icons/hicolor/scalable
/nix/store/qyzba1brkjh4fcvqy724chl83f61qw32-tremotesf-2.3.0/share/icons/hicolor/scalable/apps
/nix/store/qyzba1brkjh4fcvqy724chl83f61qw32-tremotesf-2.3.0/share/icons/hicolor/scalable/apps/org.equeim.Tremotesf.svg
/nix/store/qyzba1brkjh4fcvqy724chl83f61qw32-tremotesf-2.3.0/share/icons/hicolor/24x24
/nix/store/qyzba1brkjh4fcvqy724chl83f61qw32-tremotesf-2.3.0/share/icons/hicolor/24x24/apps
/nix/store/qyzba1brkjh4fcvqy724chl83f61qw32-tremotesf-2.3.0/share/icons/hicolor/24x24/apps/org.equeim.Tremotesf.png
/nix/store/qyzba1brkjh4fcvqy724chl83f61qw32-tremotesf-2.3.0/share/icons/hicolor/48x48
/nix/store/qyzba1brkjh4fcvqy724chl83f61qw32-tremotesf-2.3.0/share/icons/hicolor/48x48/apps
/nix/store/qyzba1brkjh4fcvqy724chl83f61qw32-tremotesf-2.3.0/share/icons/hicolor/48x48/apps/org.equeim.Tremotesf.png
/nix/store/qyzba1brkjh4fcvqy724chl83f61qw32-tremotesf-2.3.0/share/icons/hicolor/22x22
/nix/store/qyzba1brkjh4fcvqy724chl83f61qw32-tremotesf-2.3.0/share/icons/hicolor/22x22/apps
/nix/store/qyzba1brkjh4fcvqy724chl83f61qw32-tremotesf-2.3.0/share/icons/hicolor/22x22/apps/org.equeim.Tremotesf.png
/nix/store/qyzba1brkjh4fcvqy724chl83f61qw32-tremotesf-2.3.0/share/applications
/nix/store/qyzba1brkjh4fcvqy724chl83f61qw32-tremotesf-2.3.0/share/applications/org.equeim.Tremotesf.desktop
/nix/store/qyzba1brkjh4fcvqy724chl83f61qw32-tremotesf-2.3.0/share/metainfo
/nix/store/qyzba1brkjh4fcvqy724chl83f61qw32-tremotesf-2.3.0/share/metainfo/org.equeim.Tremotesf.appdata.xml
/nix/store/qyzba1brkjh4fcvqy724chl83f61qw32-tremotesf-2.3.0/bin
/nix/store/qyzba1brkjh4fcvqy724chl83f61qw32-tremotesf-2.3.0/bin/.tremotesf-wrapped
/nix/store/qyzba1brkjh4fcvqy724chl83f61qw32-tremotesf-2.3.0/bin/tremotesf
/nix/store/qyzba1brkjh4fcvqy724chl83f61qw32-tremotesf-2.3.0/nix-support
/nix/store/qyzba1brkjh4fcvqy724chl83f61qw32-tremotesf-2.3.0/nix-support/propagated-build-inputs
```

And it is available in my setup. But I concede that I could be missing some nuance/system integration piece.
