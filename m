From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ufraw: libexiv2.so: undefined reference
Date: Mon, 14 Sep 2020 04:04:46 +0000
Message-ID: <97946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97946
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The package `ufraw` fails to build on [current unstable channel](https://github.com/NixOS/nixpkgs/commit/e0759a49733dfc3aa225b8a7423c00da6e1ecb67) due to `exiv2` issue. Suspecting https://github.com/NixOS/nixpkgs/commit/b181edb32282f1fd0d0359f60d81e8dca9f91c21 (and subsequent `exiv2` changes) as possible cause, tried downgrading to the commit just before that one (https://github.com/NixOS/nixpkgs/commit/2b575c5f1f287293a5dbfab3e9963519e713fd3b) and it works.
```
...
In file included from ufraw_lens_ui.c:21:0:
/nix/store/c486x0ydwsgzhpj6lggxys9znjdnp5m0-lensfun-0.3.95/include/lensfun/lensfun.h:2137:37: note: declared here
 DEPRECATED LF_EXPORT const lfLens **lf_db_find_lenses_hd (
                                     ^~~~~~~~~~~~~~~~~~~~
  AR       libufraw.a
ar: `u' modifier ignored since `D' is the default (see `U')
  GEN      ufraw-batch
/nix/store/iygzjy14i075hkxr2gq8cpfjvk2rkx0b-binutils-2.31.1/bin/ld: /nix/store/7msa09m8fkpxyraf8g7mqgc2bj08yzph-exiv2-0.27.3/lib/libexiv2.so: undefined reference to `std::__cxx11::basic_ostringstream<char, std::char_traits<char>, std::allocator<char> >::basic_ostringstream()@GLIBCXX_3.4.26'
/nix/store/iygzjy14i075hkxr2gq8cpfjvk2rkx0b-binutils-2.31.1/bin/ld: /nix/store/7msa09m8fkpxyraf8g7mqgc2bj08yzph-exiv2-0.27.3/lib/libexiv2.so: undefined reference to `std::__cxx11::basic_stringstream<char, std::char_traits<char>, std::allocator<char> >::basic_stringstream()@GLIBCXX_3.4.26'
collect2: error: ld returned 1 exit status
make[2]: *** [Makefile:813: ufraw-batch] Error 1
make[2]: Leaving directory '/build/source'
make[1]: *** [Makefile:1060: all-recursive] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:610: all] Error 2
builder for '/nix/store/9ygxgfbwb2kgwy419rlh9g79xz7wa9ih-ufraw-unstable-2019-06-12.drv' failed with exit code 2
error: build of '/nix/store/9ygxgfbwb2kgwy419rlh9g79xz7wa9ih-ufraw-unstable-2019-06-12.drv' failed

```
**To Reproduce**

1. `nix-shell -p ufraw`

**Expected behavior**

Package installs.

**Notify maintainers**

@gloaming @jtojnar

**Metadata**
```yaml
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.16, NixOS, 21.03pre243434.e0759a49733 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-21.03pre243434.e0759a49733, home-manager"`
 - channels(austin): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - gimp-with-plugins
  - ufraw
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97946
