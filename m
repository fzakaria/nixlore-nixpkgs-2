From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: keepassxc 2.6.6 doesn't build on darwin
Date: Mon, 09 May 2022 10:38:46 +0000
Message-ID: <172165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172165
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See Hydra failure:

https://hydra.nixos.org/build/175226618

```
[ 26%] Building CXX object src/CMakeFiles/keepassx_core.dir/gui/styles/base/BaseStyle.cpp.o
/tmp/nix-build-keepassxc-2.6.6.drv-0/source/src/gui/styles/base/BaseStyle.cpp:295:84: error: no member named 'MacOSBigSur' in 'QOperatingSystemVersion'
                if (QOperatingSystemVersion::current() >= QOperatingSystemVersion::MacOSBigSur) {
                                                          ~~~~~~~~~~~~~~~~~~~~~~~~~^
/tmp/nix-build-keepassxc-2.6.6.drv-0/source/src/gui/styles/base/BaseStyle.cpp:302:84: error: no member named 'MacOSBigSur' in 'QOperatingSystemVersion'
                if (QOperatingSystemVersion::current() >= QOperatingSystemVersion::MacOSBigSur) {
                                                          ~~~~~~~~~~~~~~~~~~~~~~~~~^
2 errors generated.
make[2]: *** [src/CMakeFiles/keepassx_core.dir/build.make:1182: src/CMakeFiles/keepassx_core.dir/gui/styles/base/BaseStyle.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:620: src/CMakeFiles/keepassx_core.dir/all] Error 2
make: *** [Makefile:166: all] Error 2
builder for '/nix/store/lxz5mh63aqj2h8kkhf5s6n29jfzv7mhi-keepassxc-2.6.6.drv' failed with exit code 2
```

I could not find anything directly keepassxc-related in the changes on hydra from last successful to first failing build.

CC @jonafato @NixOS/darwin-maintainers 

Also relevant: Version bump to 2.7: https://github.com/NixOS/nixpkgs/pull/166010
A fix for this issue might give a merge conflict there in the worst case, or alleviate the build problems there in the best case.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172165
