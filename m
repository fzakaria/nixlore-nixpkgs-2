From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6.qtbase: Could not find qmake spec 'linux-g++'
Date: Sun, 14 Aug 2022 16:46:00 +0000
Message-ID: <186599.c1214413226@nixpkgs.nixlore.dev>
In-Reply-To: <186599@nixpkgs.nixlore.dev>
References: <186599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186599#issuecomment-1214413226
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracked it down to these lines:
```
qarma-unstable> DEBUG 1: /nix/store/dn37lw8x5wl4f4xq6xzikx5fj4kdk8cf-qtbase-6.3.1-dev/mkspecs/features/qt_config.prf:3: QMAKE_QT_CONFIG := /nix/store/bpm1v3kgy3qkvy8fb1yfy3i39gm0wcca-qtbase-6.3.1/mkspecs/qconfig.pri
qarma-unstable> DEBUG 1: /nix/store/dn37lw8x5wl4f4xq6xzikx5fj4kdk8cf-qtbase-6.3.1-dev/mkspecs/features/qt_config.prf:4: calling built-in exists(/nix/store/bpm1v3kgy3qkvy8fb1yfy3i39gm0wcca-qtbase-6.3.1/mkspecs/qconfig.pri)
qarma-unstable> DEBUG 1: /nix/store/dn37lw8x5wl4f4xq6xzikx5fj4kdk8cf-qtbase-6.3.1-dev/mkspecs/features/qt_config.prf:5: calling built-in debug(1, "Cannot load qconfig.pri!")
qarma-unstable> DEBUG 1: Project DEBUG: Cannot load qconfig.pri!
```
