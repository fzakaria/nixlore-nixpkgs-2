From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `libbitcoin` will fail the build with gcc-11: dictionary.hpp:32:21: error: 'size_t' does not name a type
Date: Sun, 31 Oct 2021 08:38:21 +0000
Message-ID: <143952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143952
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due headers changes `gcc-11` fails to build `libbitcoin`:
```
$ nix-build -E 'with import <nixpkgs> {}; libbitcoin.override { stdenv = gcc11Stdenv; }'
...
In file included from src/wallet/dictionary.cpp:19:
./include/bitcoin/bitcoin/wallet/dictionary.hpp:32:21: error: 'size_t' does not name a type
   32 | static BC_CONSTEXPR size_t dictionary_size = 2048;
      |                     ^~~~~~
./include/bitcoin/bitcoin/wallet/dictionary.hpp:25:1: note: 'size_t' is defined in header '<cstddef>'; did you forget to '#include <cstddef>'?
   24 | #include <bitcoin/bitcoin/compat.hpp>
  +++ |+#include <cstddef>
   25 |
```
### Notify maintainers

None.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: libbitcoin
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143952
