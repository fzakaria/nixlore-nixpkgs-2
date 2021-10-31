From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `exempi` will fail the build with gcc-11: error: static assertion failed: comparison object must be invocable as const
Date: Sun, 31 Oct 2021 10:02:16 +0000
Message-ID: <143966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143966
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gcc-11` now enforces comparators to be invocable as `const`:
```
$ nix-build -E 'with import <nixpkgs> {}; exempi.override { stdenv = gcc11Stdenv; }'
...
P2_Support.cpp:286:22:   required from here
/nix/store/rcnyjn7ar46jsd5dcmfdckc4kr47qja9-gcc-11.1.0/include/c++/11.1.0/bits/stl_tree.h:770:15: error: static assertion failed: comparison object must be invocable as const
  770 |               is_invocable_v<const _Compare&, const _Key&, const _Key&>,
      |               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
```
### Notify maintainers

None.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: exempi
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143966
