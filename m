From: "swarnpriya" <swarnpriya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to build libxml2 in latest macos
Date: Wed, 24 Jun 2020 15:35:31 +0000
Message-ID: <91414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91414
X-GitHub-Login: swarnpriya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unable to build libxml2

Repro: nix-env -i libxml2

make[4]: Entering directory '/private/var/folders/7g/1ptqqd597r76dqzk7hjy0bgc0000gn/T/nix-build-libxml2-2.9.10.drv-0/libxml2-2.9.10/python'
  CC       libxml.lo
  CC       libxml2-py.lo
  CC       types.lo
libxml.c:1649:43: warning: passing 'unsigned char *' to parameter of type 'const char *' converts between pointers to integer types with different sign [-Wpointer-sign]
        message = libxml_charPtrConstWrap(ptr);
                                          ^~~
./libxml_wrap.h:240:48: note: passing argument to parameter 'str' here
PyObject * libxml_charPtrConstWrap(const char *str);
                                               ^
1 warning generated.
  CCLD     libxml2mod.la
ld: library not found for -lintl
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make[4]: *** [Makefile:600: libxml2mod.la] Error 1
make[4]: Leaving directory '/private/var/folders/7g/1ptqqd597r76dqzk7hjy0bgc0000gn/T/nix-build-libxml2-2.9.10.drv-0/libxml2-2.9.10/python'
make[3]: *** [Makefile:694: all-recursive] Error 1
make[3]: Leaving directory '/private/var/folders/7g/1ptqqd597r76dqzk7hjy0bgc0000gn/T/nix-build-libxml2-2.9.10.drv-0/libxml2-2.9.10/python'
make[2]: *** [Makefile:528: all] Error 2
make[2]: Leaving directory '/private/var/folders/7g/1ptqqd597r76dqzk7hjy0bgc0000gn/T/nix-build-libxml2-2.9.10.drv-0/libxml2-2.9.10/python'
make[1]: *** [Makefile:1479: all-recursive] Error 1
make[1]: Leaving directory '/private/var/folders/7g/1ptqqd597r76dqzk7hjy0bgc0000gn/T/nix-build-libxml2-2.9.10.drv-0/libxml2-2.9.10'
make: *** [Makefile:893: all] Error 2
builder for '/nix/store/xcqdl8cfjjbjvh7g9ka0ip3r4awy80a8-libxml2-2.9.10.drv' failed with exit code 2
error: build of '/nix/store/xcqdl8cfjjbjvh7g9ka0ip3r4awy80a8-libxml2-2.9.10.drv' failed

**Metadata**
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.5.0, macOS 10.15.5`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.6`
 - channels(swarnpriya): `"nixpkgs-20.09pre230446.a84cbb60f02"`
 - nixpkgs: `/Users/swarnpriya/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91414
