From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qtbase-setup-hook bring unexpected QT_NO_DEBUG to development environment
Date: Mon, 28 Aug 2023 06:50:43 +0000
Message-ID: <251918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251918
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`qtbase-setup-hook` will directly append `QT_NO_DEBUG` to `NIX_CFLAGS_COMPILE` if qtbase is not compiled with debug enabled

https://github.com/NixOS/nixpkgs/blob/cf2004afe4d4b95a295c63c911e949e40915eedb/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh#L20-L22

```bash
>>> nix-shell -p qt6.qtbase
>>> echo $NIX_CFLAGS_COMPILE 
-frandom-seed=5481wmj9zl -DQT_NO_DEBUG -isystem ...
```

If we use nix-shell/nix-direnv to configure development environments, this compilation parameter will cause some trouble and affect the debugging for qt-based software. For example, Q_ASSERT will be completely invalid, even if I use `cmakeBuildType="Debug"`

Some debugging for software does not need the debug symbols of qtbase itself, but QT_NO_DEBUG will have adverse effects(***for software development on NixOS, not packaging***). I hope there is a way not to add this environment variable

@NixOS/qt-kde  （qt issue,  nothing to do with kde

---
GitHub: https://github.com/NixOS/nixpkgs/issues/251918
