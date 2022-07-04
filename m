From: "slococo" <slococo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error building curl 7.83.1
Date: Mon, 04 Jul 2022 14:41:58 +0000
Message-ID: <180123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180123
X-GitHub-Login: slococo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build *curl-static-x86_64-unknown-linux-musl-7.83.1* in a docker container running Arch Linux.

### Build log
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/a2qkjmdx9rmmnmiy8gdiaihc605niink-curl-7.83.1.tar.bz2
source root is curl-7.83.1
setting SOURCE_DATE_EPOCH to timestamp 1652250163 of file curl-7.83.1/tests/data/Makefile.in
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/gdqnvkbp6nnrvww108adb7nvjgrpdxzb-7.79.1-darwin-no-systemconfiguration.patch
File configure is read-only; trying to patch anyway
patching file configure
Hunk #1 succeeded at 20929 (offset 119 lines).
Hunk #2 succeeded at 22274 with fuzz 2 (offset 63 lines).
patching file lib/curl_setup.h
Hunk #1 succeeded at 239 (offset -8 lines).
applying patch /nix/store/12ifkgi01pxy7cy5chndmwy73kacgd0m-7.83.1-quiche-support-ca-fallback.patch
patching file lib/vquic/quiche.c
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
fixing libtool script ./ltmain.sh
./configure
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j1 -l1 SHELL=/nix/store/j9rc786ylq8cid4zgcn6idknilkbd4ax-bash-5.1-p16/bin/bash
./configure
configure: error: cannot find sources (lib/urldata.h) in . or ..
make: *** [Makefile:24: all] Error 1
```

### Metadata
This won't give any output because I am using `flake.nix`.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
[...] default.nix [...] No such file or directory
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/180123
