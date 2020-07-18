From: "mroman42" <mroman42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kiwix fails to build
Date: Sat, 18 Jul 2020 23:00:23 +0000
Message-ID: <93447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93447
X-GitHub-Login: mroman42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Kiwix fails to build with a C++ code error.

**To Reproduce**
Steps to reproduce the behavior:
1. `export NIXPKGS_ALLOW_INSECURE=1`, because the package is marked as insecure,
2. `nix-env -iA nixos.kiwix`

**Expected behavior**
Kiwix builds.

**Additional context**
The error:
```
In file included from ../../../src/common/pathTools.h:40,
                 from ../../../src/common/kiwix/reader.h:33,
                 from zimAccessor.cpp:59:
../../../src/common/stringTools.h:49:33: error: variable or field 'printStringInHexadecimal' declared void
   49 |   void printStringInHexadecimal(UnicodeString s);
      |                                 ^~~~~~~~~~~~~
../../../src/common/stringTools.h:49:33: error: 'UnicodeString' was not declared in this scope; did you mean 'icu_64::UnicodeString'?
   49 |   void printStringInHexadecimal(UnicodeString s);
      |                                 ^~~~~~~~~~~~~
      |                                 icu_64::UnicodeString
In file included from /nix/store/vpvz3710qq9jhcm3smb3mbk6j7lh47dl-icu4c-64.2-dev/include/unicode/translit.h:25,
                 from ../../../src/common/stringTools.h:23,
                 from ../../../src/common/pathTools.h:40,
                 from ../../../src/common/kiwix/reader.h:33,
                 from zimAccessor.cpp:59:
/nix/store/vpvz3710qq9jhcm3smb3mbk6j7lh47dl-icu4c-64.2-dev/include/unicode/unistr.h:289:20: note: 'icu_64::UnicodeString' declared here
  289 | class U_COMMON_API UnicodeString : public Replaceable
      |                    ^~~~~~~~~~~~~
make[4]: *** [Makefile:542: libZimAccessor_la-zimAccessor.lo] Error 1
make[4]: Leaving directory '/build/kiwix-0.9/src/components/zimAccessor'
make[3]: *** [Makefile:395: all] Error 2
make[3]: Leaving directory '/build/kiwix-0.9/src/components/zimAccessor'
make[2]: *** [Makefile:384: all-recursive] Error 1
make[2]: Leaving directory '/build/kiwix-0.9/src/components'
make[1]: *** [Makefile:396: all-recursive] Error 1
make[1]: Leaving directory '/build/kiwix-0.9/src'
make: *** [Makefile:456: all-recursive] Error 1
builder for '/nix/store/v2mvb8zdkbnsi7y4czcz6rnzd5bpdsw9-kiwix-0.9.drv' failed with exit code 2
error: build of '/nix/store/v2mvb8zdkbnsi7y4czcz6rnzd5bpdsw9-kiwix-0.9.drv' failed
```
Probably this needs to be solved for #35009.

**Notify maintainers**

@robbinch

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.51, NixOS, 20.09pre234242.c71518e75bf (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(mario): `"nixos-20.09pre234242.c71518e75bf, home-manager"`
 - channels(root): `"nixos-20.09pre234242.c71518e75bf, home-manager-20.03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: kiwix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93447
