From: "aldafu" <aldafu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Runtime error: wireshark (x86_64-darwin only)
Date: Mon, 20 Feb 2023 11:41:21 +0000
Message-ID: <217303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217303
X-GitHub-Login: aldafu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. nix-env -iA nixpkgs.wireshark

### Build log
```
[ 16%] Building C object epan/dissectors/CMakeFiles/dissectors.dir/packet-cpha.c.o
[ 16%] Building C object epan/dissectors/CMakeFiles/dissectors.dir/packet-cql.c.o
/tmp/nix-build-wireshark-qt-4.0.3.drv-1/wireshark-4.0.3/epan/dissectors/packet-couchbase.c:40:10: fatal error: 'snappy-c.h' file not found
#include <snappy-c.h>
         ^~~~~~~~~~~~
1 error generated.
make[2]: *** [epan/dissectors/CMakeFiles/dissectors.dir/build.make:3147: epan/dissectors/CMakeFiles/dissectors.dir/packet-couchbase.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[ 16%] Building C object epan/dissectors/CMakeFiles/dissectors.dir/packet-csm-encaps.c.o
/tmp/nix-build-wireshark-qt-4.0.3.drv-1/wireshark-4.0.3/epan/dissectors/packet-cql.c:25:10: fatal error: 'lz4.h' file not found
#include <lz4.h>
         ^~~~~~~
1 error generated.
make[2]: *** [epan/dissectors/CMakeFiles/dissectors.dir/build.make:3203: epan/dissectors/CMakeFiles/dissectors.dir/packet-cql.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:5806: epan/dissectors/CMakeFiles/dissectors.dir/all] Error 2
make: *** [Makefile:146: all] Error 2
error: builder for '/nix/store/w8q23yd2y5gw6nzakrnamqcyk47jv04y-wireshark-qt-4.0.3.drv' failed with exit code 2;
       last 10 log lines:
       > make[2]: *** [epan/dissectors/CMakeFiles/dissectors.dir/build.make:3147: epan/dissectors/CMakeFiles/dissectors.dir/packet-couchbase.c.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > [ 16%] Building C object epan/dissectors/CMakeFiles/dissectors.dir/packet-csm-encaps.c.o
       > /tmp/nix-build-wireshark-qt-4.0.3.drv-1/wireshark-4.0.3/epan/dissectors/packet-cql.c:25:10: fatal error: 'lz4.h' file not found
       > #include <lz4.h>
       >          ^~~~~~~
       > 1 error generated.
       > make[2]: *** [epan/dissectors/CMakeFiles/dissectors.dir/build.make:3203: epan/dissectors/CMakeFiles/dissectors.dir/packet-cql.c.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:5806: epan/dissectors/CMakeFiles/dissectors.dir/all] Error 2
       > make: *** [Makefile:146: all] Error 2
       For full logs, run 'nix log /nix/store/w8q23yd2y5gw6nzakrnamqcyk47jv04y-wireshark-qt-4.0.3.drv'.
```
### Additional context

Happy to provide anything else needed.

### Notify maintainers

@risicle

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
» nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.3.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.2`
 - channels(alexf): `"nixpkgs, nixpkgs-22.11-darwin-22.11-darwin"`
 - channels(root): `""`
 - nixpkgs: `/Users/<redacted>/.nix-defexpr/channels/nixpkgs`

output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217303
