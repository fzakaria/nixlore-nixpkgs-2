From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsStatic.systemd
Date: Thu, 21 Oct 2021 13:37:23 +0000
Message-ID: <142472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142472
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice to have a static build of systemd, since many things depend on it.

Upstream doesn't support static linking of binaries, and also doesn't allow to disable building of shared libraries in the build system.
A WIP version with patches and `sed`s to fix this is available here:
https://github.com/yu-re-ka/nixpkgs/commit/fabe8b799ffa6c663a6927dac1b44605d4001623

However, there is one more technical obstacle. The symbol names from different dependencies conflict with eachother. `util-linux`'s `libmount.a` and `kmod`'s `libkmod.a` both have a `mkdir_p` symbol.
If anyone is aware of tooling to prefix all hidden/non-exported symbols in a static library, that would be really useful.

CC @alyssais

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142472
