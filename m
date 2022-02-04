From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: v8 fails to build on darwin
Date: Fri, 04 Feb 2022 03:36:15 +0000
Message-ID: <158076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158076
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
V8 fails to build with:
```
In file included from ../../src/libplatform/tracing/trace-writer.cc:14:
../../src/libplatform/tracing/recorder.h:17:10: fatal error: 'os/signpost.h' file not found
#include <os/signpost.h>
         ^~~~~~~~~~~~~~~
1 error generated.
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. build v8 from latest unstable (v8-9.7.106.18)

### Additional context

It seems the same issue has been discussed and fixed for nodejs here https://github.com/NixOS/nixpkgs/pull/132543 so the fix for v8 should be similar.

### Notify maintainers
@cstrahan @proglodyte @matthewbauer

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.3.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.6.0`
 - channels(viraptor): `"home-manager-21.11.tar.gz, unstable"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158076
