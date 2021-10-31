From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `crc32c` will fail the build with gcc-11: error: 'numeric_limits' is not a member of 'std'
Date: Sun, 31 Oct 2021 09:00:35 +0000
Message-ID: <143957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143957
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gcc-11` slightly change headers layout and exposed missing includes:
```
$ nix-build -E 'with import <nixpkgs> {}; crc32c.override { stdenv = gcc11Stdenv; }'
...
In file included from /build/source/third_party/benchmark/src/benchmark_register.cc:15:
/build/source/third_party/benchmark/src/benchmark_register.h: In function 'typename std::vector<T>::iterator benchmark::internal::AddPowers(std::vector<T>*, T, T, int)':
/build/source/third_party/benchmark/src/benchmark_register.h:22:30: error: 'numeric_limits' is not a member of 'std'
   22 |   static const T kmax = std::numeric_limits<T>::max();
      |                              ^~~~~~~~~~~~~~
```
### Notify maintainers

@andir

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: crc32c
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143957
