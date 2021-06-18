From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/test-driver: Fix passing passthru attribute
Date: Fri, 18 Jun 2021 12:22:01 +0000
Message-ID: <127346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127346
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently this looks like it was forgotten when doing commit 3884ff70badca0c93c717e6190946a9a2846e948, which refactored the test runner and driver a bit.

The `passthru` argument actually was correctly reintroduced in `setupDriverForTest`, but the actual `makeTest` function didn't use it.

This fixes the nixpkgs tarball job, which previously failed with:

```
attribute 'elkPackages' missing, at /build/source/pkgs/tools/misc/logstash/6.x.nix:58:30
```

Fixes: https://github.com/NixOS/nixpkgs/issues/127274

---
GitHub: https://github.com/NixOS/nixpkgs/pull/127346
base-commit: 3b6c3bee9174dfe56fd0e586449457467abe7116
