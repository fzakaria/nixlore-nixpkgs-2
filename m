From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt5.qtbase, qt6.qtbase: hardcode QT_QPA_PLATFORM_PLUGIN_PATH too avoid omitting
Date: Sat, 14 Jan 2023 20:35:06 +0000
Message-ID: <210744.c1382911027@nixpkgs.nixlore.dev>
In-Reply-To: <210744@nixpkgs.nixlore.dev>
References: <210744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210744#issuecomment-1382911027
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see only `QT_PLUGIN_PATH` in `wrapQtAppsHook` and `git grep` does show this variable is needed
```
git grep QT_QPA_PLATFORM_PLUGIN_PATH
pkgs/applications/graphics/pixinsight/default.nix:    "--set QT_QPA_PLATFORM_PLUGIN_PATH $out/opt/PixInsight/bin/lib/qt-plugins/platforms"
pkgs/applications/networking/p2p/tribler/default.nix:        --set QT_QPA_PLATFORM_PLUGIN_PATH ${qt5.qtbase.bin}/lib/qt-*/plugins/platforms \
pkgs/applications/networking/p2p/tribler/default.nix:    export QT_QPA_PLATFORM_PLUGIN_PATH=$(echo ${qt5.qtbase.bin}/lib/qt-*/plugins/platforms)
```

Is their a wrapQtLibraryHook ? If no then this PR fix this needed use case.

> If it fails during tests, you will probably need to set the environment variables yourself.

I have bought about this but it case another projet have qt in test it will fail and someone else will loose time in fixing the same issue. I opt to fix at the root cause so it will just works for others app/testsuite. We do already this for binary with patchelf so I think it will benefit us.
