From: "hamishmack" <hamishmack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openssl: Fix windows cross compile
Date: Tue, 02 May 2023 11:47:04 +0000
Message-ID: <229465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229465
X-GitHub-Login: hamishmack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Windows cross compile of openssl was broken by 18f1be707120b0bb5e2ddfb5058bc8d3c16f18cb

You can test with:

```
nix build .#pkgsCross.mingwW64.openssl
```

It currently fails because of https://github.com/NixOS/nixpkgs/issues/120726

This fix disables the use of `makeWrapper` when `!stdenv.hostPlatform.isWindows` in the same way the old version skipped using `c_rehash` for windows builds to work.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/229465
base-commit: 72453271bb8e9adb053407b1f7feff8412e53527
