From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3 library build is not deterministic
Date: Wed, 30 Dec 2020 09:42:02 +0000
Message-ID: <107951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107951
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When building python3 twice, the result is not always bit-by-bit the same. This makes it harder to audit whether binaries/images have been built correctly. For more information on why this is useful see https://reproducible-builds.org .

**To Reproduce**

`nix-build '<nixpkgs>' -A python3 --check`

**Additional context**

Notably, the ordering of some symbols (`​_Py_Mangle`, `​PyEval_GetGlobals`, several `_PyErr` ones) is not stable.

Setting `enableParallelBuilding` to false doesn't help.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107951
