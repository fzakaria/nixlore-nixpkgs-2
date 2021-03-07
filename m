From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnu-config broke powerpc64-unknown-linux-elfvN config parsing
Date: Sun, 07 Mar 2021 05:22:55 +0000
Message-ID: <115312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115312
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
f22e410621063fffa9c8d151d84204d56cfe80e7 broke parsing of powerpc64 abi-specific configs `powerpc64-unknown-linux-elfv1` and `powerpc64-unknown-linux-elfv2`.  Previously these ad hoc ELF ABI specifiers passed through fine. Since https://git.savannah.gnu.org/cgit/config.git/commit/?id=5e531d391852a54e7fab2d8ff55625fca514b305 (cc @Ericson2314) they error with:

```
checking host system type... Invalid configuration `powerpc64-unknown-linux-elfv2': Kernel `linux' not known to work with OS `elfv2'.
configure: error: /nix/store/f7jzmxq9bpbxsg69cszx56mw14n115n5-bash-4.4-p23/bin/bash /build/build/../glibc-2.32/scripts/config.sub powerpc64-unknown-linux-elfv2 failed
```
(https://hydra.nixos.org/build/137824567)

It's possible this only worked due to gnu-config being permissive with its parsing. The `-elfv2` abi suffix is just a convention I came up with for powerpc64 weirdness, so I'm open to changing the way this is specified, if there is a more established convention for this.

**To Reproduce**
`nix-build . --arg crossSystem '{ config = "powerpc64-unknown-linux-elfv2"; }' -A stdenv.cc.libc`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115312
