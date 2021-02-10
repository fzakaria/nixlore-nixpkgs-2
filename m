From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildFHSUserEnv: add an option to remove /run/current-system/sw/bin
Date: Wed, 10 Feb 2021 12:40:13 +0000
Message-ID: <112649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112649
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
buildFHSUserEnv can be used to create FHS-like environments with `/bin` paths etc.
But, glibc/env remain nix-patched with `/run/current-system/sw/bin` preceding `/bin/sh` as default search path
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/glibc/fix_path_attribute_in_getconf.patch#L6
And since `/run` is mounted to FHS-env it becomes impossible to force custom executables to take precedence over ones from `/run` (setting explicit `PATH=...` works only as long as nobody resets it in FHS env life)
https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/build-fhs-userenv/chrootenv/chrootenv.c#L21

**To Reproduce**
1. build FHS env
2. check that `/run/current-system/sw/bin` does not point to environment defined by FHS
3. check that default search path doesn't treat /bin as first priority
(may add concrete sample commands later)

**Expected behavior**
It should be possible to say define custom bash in FHS env such that it is always used rather than nixpkgs bash (the only exception is calling into nixpkgs paths of course).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/112649
