From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_qt6.qtwebengine:_correct_how_NIX=5FBUILD=5FCORE?= =?utf-8?q?S_is_propagated_to_the_gn_=E2=80=A6?=
Date: Sun, 16 Oct 2022 04:37:09 +0000
Message-ID: <196224.c1279889953@nixpkgs.nixlore.dev>
In-Reply-To: <196224@nixpkgs.nixlore.dev>
References: <196224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196224#issuecomment-1279889953
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing with `nix build -j 1 --cores 1 .#qt6Packages.qtwebengine`, at times it still used many cc instances for the first build step. The build step with 30k steps does seem to be fixed.

```
qtwebengine> [5/253] Performing build step for 'gn'
qtwebengine> [0/1] Generating gn
qtwebengine> ninja: Entering directory `/build/qtwebengine-everywhere-src-6.4.0/build/src/gn/Release'
qtwebengine> [1/195] CXX src/base/third_party/icu/icu_utf.o
...
```

This was the section that still used 32 cores.
