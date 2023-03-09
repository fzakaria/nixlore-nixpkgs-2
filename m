From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt5 cross compilation
Date: Thu, 09 Mar 2023 10:09:48 +0000
Message-ID: <220320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220320
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PRs below will allow to cross-compile all of QT-5 *except* qtwebengine.  I'm working on that.  I'll close this issue when it happens.  In the meantime, any clues on why `qtwebengine` fails like this are welcome:

```
nix build -f . -L pkgsCross.aarch64-multiplatform.qt5.qtwebengine
...
qtwebengine-aarch64-unknown-linux-gnu> Project ERROR: Unknown module(s) in QT: qml-private quick-private
qtwebengine-aarch64-unknown-linux-gnu> make[2]: *** [Makefile:65: sub-core_generator-pro-make_first] Error 3
qtwebengine-aarch64-unknown-linux-gnu> make[2]: Leaving directory '/build/source/src/core'
qtwebengine-aarch64-unknown-linux-gnu> make[1]: *** [Makefile:79: sub-core-make_first] Error 2
qtwebengine-aarch64-unknown-linux-gnu> make[1]: Leaving directory '/build/source/src'
qtwebengine-aarch64-unknown-linux-gnu> make: *** [Makefile:49: sub-src-make_first] Error 2
```

The interwebs say it's because qmake can't find qtdeclarative.

- https://github.com/NixOS/nixpkgs/pull/220310
- https://github.com/NixOS/nixpkgs/pull/220311
- https://github.com/NixOS/nixpkgs/pull/220314
- https://github.com/NixOS/nixpkgs/pull/220312
- https://github.com/NixOS/nixpkgs/pull/220313
- https://github.com/NixOS/nixpkgs/pull/220314
- https://github.com/NixOS/nixpkgs/pull/220315
- https://github.com/NixOS/nixpkgs/pull/220316
- https://github.com/NixOS/nixpkgs/pull/220319
- https://github.com/NixOS/nixpkgs/pull/220374
- https://github.com/NixOS/nixpkgs/pull/220431

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220320
