From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.60.0 -> 1.61.0
Date: Sat, 21 May 2022 09:52:02 +0000
Message-ID: <173631.c1133590935@nixpkgs.nixlore.dev>
In-Reply-To: <173631@nixpkgs.nixlore.dev>
References: <173631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173631#issuecomment-1133590935
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(likely noise, but I can't hide this comment)

Ones which work on darwin-aarch64 master, fail on nixpgs-review, but appear to be nothing to do with this PR.

bsnes-hd-10.6-beta (works on master):
```
Error: builder for '/nix/store/rizpmhl6zqk2nql21ak8hq8iqln418v1-bsnes-hd-10.6-beta.drv' failed with exit code 2;
       last 10 log lines:
       >     ^~~~~~~~~~~~
       >     Application
       > ../hiro/core/application.hpp:2:8: note: 'Application' declared here
       > struct Application {
       >        ^
       > fatal error: too many errors emitted, stopping now [-ferror-limit=]
       > 20 errors generated.
       > make: *** [../hiro/GNUmakefile:73: obj/hiro-gtk3.o] Error 1
```
Lua (works on master):
```
error: builder for '/nix/store/x4lc9133ypkc2y311gnkkkwmixi5qf4s-lua-2.1.0.drv' failed with exit code 1;
       last 10 log lines:
       > No pkg-config found
       > Using runghc version 9.0.2 found on system at:
       > /nix/store/hba3lasnwfq1ibhdvf3kjxcm8fb1b75s-ghc-9.0.2/bin/runghc
       > Using strip found on system at:
       > /nix/store/630b4hj9z3gj62c4fw3q7sxy1akql5l4-clang-wrapper-11.1.0/bin/strip
       > Using tar found on system at:
       > /nix/store/xvl9fyl923ac1h2m19hb9qcvg06ia00l-gnutar-1.34/bin/tar
       > No uhc found
       > building
       > Preprocessing library for lua-2.1.0..
```
Luarocks (works on master):
```
error: builder for '/nix/store/hxj1i98a2rb5z9qpd3y02bgy7dmdadr7-luarocks-3.8.0.drv' failed with exit code 2;
       last 10 log lines:
       > mkdir -p .luarocks
       > cp ./build/config-.lua .luarocks/config-.lua
       > rm -f src/luarocks/core/hardcoded.lua
       > echo "#!/bin/sh" > luarocks
       > echo "unset LUA_PATH LUA_PATH_5_2 LUA_PATH_5_3 LUA_PATH_5_4 LUA_CPATH LUA_CPATH_5_2 LUA_CPATH_5_3 LUA_CPATH_5_4" >> luarocks
       > echo 'LUAROCKS_SYSCONFDIR="/nix/store/m2kif3dkmm350f5x8cf98zk02r6krpq5-luarocks-3.8.0/etc/luarocks" LUA_PATH="/private/tmp/nix-build-luarocks-3.8.0.drv-0/source/src/?.lua;;" exec "/nix/store/wd8hrv7ddw7ls82hmy1bssj5ilgyi90p-lua-5.1.5/bin/lua" "/private/tmp
/nix-build-luarocks-3.8.0.drv-0/source/src/bin/luarocks" --project-tree="/private/tmp/nix-build-luarocks-3.8.0.drv-0/source/lua_modules" "$@"' >> luarocks
       > chmod +rx ./luarocks
       > ./luarocks init
       > make: *** [GNUmakefile:57: luarocks] Killed: 9
       > make: *** Deleting file 'luarocks'
```
mikutter (works on master):
```
error: builder for '/nix/store/1q00cvw2gjfmda100yf45iv0d7px32fa-mikutter-4.1.4.drv' failed with exit code 137;
       last 10 log lines:
       > post-installation fixup
       > rewriting symlink /nix/store/342bkdwz33wz2m2y1s9c0zqvzzab69hv-mikutter-4.1.4/Applications/mikutter.app/Contents/MacOS/mikutter to be relative to /nix/store/342bkdwz33wz2m2y1s9c0zqvzzab69hv-mikutter-4.1.4
       > strip is /nix/store/bi8ya5scc3305x4wa4nay5gmvriq4pxv-cctools-port-949.0.1/bin/strip
       > stripping (with command strip and flags -S) in /nix/store/342bkdwz33wz2m2y1s9c0zqvzzab69hv-mikutter-4.1.4/bin
       > patching script interpreter paths in /nix/store/342bkdwz33wz2m2y1s9c0zqvzzab69hv-mikutter-4.1.4
       > /nix/store/342bkdwz33wz2m2y1s9c0zqvzzab69hv-mikutter-4.1.4/opt/mikutter/core/miku/miku.rb: interpreter directive changed from "#! /usr/bin/ruby" to "/nix/store/qnqacjkzxmzkwhbvn45a3cz05yywjiqk-wrapped-ruby-mikutter-gems/bin/ruby"
       > /nix/store/342bkdwz33wz2m2y1s9c0zqvzzab69hv-mikutter-4.1.4/opt/mikutter/.mikutter.rb-wrapped: interpreter directive changed from "#!/bin/sh" to "/nix/store/lkw407y1x1v5bg6hc290c5ry1qaabbgl-bash-5.1-p16/bin/sh"
       > /nix/store/342bkdwz33wz2m2y1s9c0zqvzzab69hv-mikutter-4.1.4/opt/mikutter/test.rb: interpreter directive changed from "#! /usr/bin/ruby" to "/nix/store/qnqacjkzxmzkwhbvn45a3cz05yywjiqk-wrapped-ruby-mikutter-gems/bin/ruby"
       > running install tests
       > /nix/store/3zqj93rzxlff2945pn58wwdd6g5v655q-stdenv-darwin/setup: line 1386: 53481 Killed: 9               $out/bin/mikutter --confroot="$testDir" --plugin=test_plugin --debug
```
freeciv (works on master):
```
error: builder for '/nix/store/gjab97jzhmgapr96az83nkr0951rnsz7-freeciv-2.6.6.drv' failed with exit code 2;
       last 10 log lines:
       > clang-11: error: linker command failed with exit code 137 (use -v to see invocation)
       > make[4]: *** [Makefile:641: tolua] Error 137
       > make[4]: Leaving directory '/private/tmp/nix-build-freeciv-2.6.6.drv-0/source/dependencies/tolua-5.2/src/bin'
       > make[3]: *** [Makefile:610: all-recursive] Error 1
```
geoclue2 (works on master):
```
error: builder for '/nix/store/kqcmv39idy6cxwpf2i7scmi23gzwmwfn-geoclue-2.5.7.drv' failed with exit code 1;
       last 10 log lines:
       > [71/76] Generating demo/geoclue-where-am-i.desktop with a custom command
       > [72/76] Compiling C object demo/agent.p/meson-generated_.._.._interface_geoclue-agent-interface.c.o
       > [73/76] Compiling C object demo/agent.p/gclue-service-agent.c.o
       > FAILED: demo/agent.p/gclue-service-agent.c.o
       > clang -Idemo/agent.p -Idemo -I../demo -I. -I.. -Ipublic-api -I../public-api -Iinterface -I/nix/store/c5ch1qzhd6vhiy1cdzjyj9siwchn90k1-glib-2.72.1-dev/include/glib-2.0 -I/nix/store/vclpi6g4pcwxnsiigiyqch2pgwsvyyg9-glib-2.72.1/lib/glib-2.0/include -I/nix/sto
re/c5ch1qzhd6vhiy1cdzjyj9siwchn90k1-glib-2.72.1-dev/include -I/nix/store/c5ch1qzhd6vhiy1cdzjyj9siwchn90k1-glib-2.72.1-dev/include/gio-unix-2.0 -I/nix/store/b59z7z3sa17zg3p492wb37790qykqin0-libnotify-0.7.12-dev/include -I/nix/store/gsyr8dyxyg7fkwpzc63j676w8j5f0s1s-g
dk-pixbuf-2.42.8-dev/include/gdk-pixbuf-2.0 -fcolor-diagnostics -Wall -Winvalid-pch -O0 -MD -MQ demo/agent.p/gclue-service-agent.c.o -MF demo/agent.p/gclue-service-agent.c.o.d -o demo/agent.p/gclue-service-agent.c.o -c ../demo/gclue-service-agent.c
       > ../demo/gclue-service-agent.c:26:10: fatal error: 'gio/gdesktopappinfo.h' file not found
       > #include <gio/gdesktopappinfo.h>
       >          ^~~~~~~~~~~~~~~~~~~~~~~
       > 1 error generated.
       > ninja: build stopped: subcommand failed.
```
