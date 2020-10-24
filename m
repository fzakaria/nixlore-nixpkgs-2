From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] kdeApplications: Use latest qt515 by default
Date: Sat, 24 Oct 2020 09:55:38 +0000
Message-ID: <101369.c715890680@nixpkgs.nixlore.dev>
In-Reply-To: <101369@nixpkgs.nixlore.dev>
References: <101369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101369#issuecomment-715890680
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to rebuild my system using this PR.
One problem is that after reboot sddm starts with errors
1. First virtual keyboard is shown (instead of normal login screen)
2. If I press enter on virtual keyboard then login screen is shown but it uses default theme and there is error message
```
Login failed
The current theme cannot be loaded due to the errors below, please select another theme.
file:///run/current-system/sw/share/sddm/themes/breeze/Main.qml:24:1: plugin cannot be loaded for module "QtGraphicalEffects": The plugin '/nix/store/cxrlnws0arc6sgw08lz9ryyiknqcyvr3-qtgraphicaleffects-5.15.0/lib/qt-5.15.0/qml/QtGraphicalEffects/libqtgraphicaleffectsplugin.so' uses incompatible Qt library. (5.15.0) [release]'
```
3. Entering password on this login screen works.
4. Everything else after login seems to work fine (plasma/KDE apps)
5. Issue https://github.com/NixOS/nixpkgs/issues/98268 is also solved. Qt apps (smplayer, qjackctl) use breeze theme selected in system settings.
