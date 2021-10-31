From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `monkeysAudio` will fail the build with gcc-11: error: macro "min" passed 3 arguments, but takes just 2
Date: Sun, 31 Oct 2021 09:20:32 +0000
Message-ID: <143960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143960
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like some kind of macro vs template function clash:
```
$ nix-build -E 'with import <nixpkgs> {}; monkeysAudio.override { stdenv = gcc11Stdenv; }'
...
/nix/store/wadmyilr414n7bimxysbny876i2vlm5r-bash-5.1-p8/bin/bash ../../libtool --tag=CXX --mode=compile g++ -DHAVE_CONFIG_H -I. -I. -I.     -O3 -Wall -pedantic -Wno-long-long -c -o GlobalFunctions.lo GlobalFunctions.cpp
mkdir .libs
 g++ -DHAVE_CONFIG_H -I. -I. -I. -O3 -Wall -pedantic -Wno-long-long -c GlobalFunctions.cpp  -fPIC -DPIC -o .libs/GlobalFunctions.o
In file included from /nix/store/rcnyjn7ar46jsd5dcmfdckc4kr47qja9-gcc-11.1.0/include/c++/11.1.0/bits/specfun.h:45,
                 from /nix/store/rcnyjn7ar46jsd5dcmfdckc4kr47qja9-gcc-11.1.0/include/c++/11.1.0/cmath:1927,
                 from /nix/store/rcnyjn7ar46jsd5dcmfdckc4kr47qja9-gcc-11.1.0/include/c++/11.1.0/math.h:36,
                 from All.h:41,
                 from GlobalFunctions.cpp:1:
/nix/store/rcnyjn7ar46jsd5dcmfdckc4kr47qja9-gcc-11.1.0/include/c++/11.1.0/bits/stl_algobase.h:278:56: error: macro "min" passed 3 arguments, but takes just 2
  278 |     min(const _Tp& __a, const _Tp& __b, _Compare __comp)
      |                                                        ^
In file included from All.h:36,
```
### Notify maintainers

None.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: monkeysAudio
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143960
