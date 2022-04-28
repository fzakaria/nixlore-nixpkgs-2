From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monitoring-plugins: Fix cross compilation
Date: Thu, 28 Apr 2022 18:15:44 +0000
Message-ID: <162201.c1112518363@nixpkgs.nixlore.dev>
In-Reply-To: <162201@nixpkgs.nixlore.dev>
References: <162201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162201#issuecomment-1112518363
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least it didn't break anything:

Result of `nixpkgs-review pr 162201` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- check-wmiplus
- monitoring-plugins

Seeing the same issue
```
rick@nixos-asus:~/nixpkgs$ nix build github:helsinki-systems/nixpkgs/fix/monitoring-plugins-cross#pkgsCross.aarch64-multiplatform.monitoring-plugins
error: builder for '/nix/store/6zjzmqffs20a2idyr9f2ksaxwhqkpcd2-monitoring-plugins-aarch64-unknown-linux-gnu-2.3.0.drv' failed with exit code 2;
       last 10 log lines:
       > libtool: link: aarch64-unknown-linux-gnu-gcc -DNP_VERSION=\"2.3\" -I/nix/store/4phqswdiiysblwffspjqqmc7001g2ybi-curl-7.81.0-dev/include -I/usr/include -I/nix/store/4phqswdiiysblwffspjqqmc7001g2ybi-curl-7.81.0-dev/include -I/usr/include -Ipicohttpparser -g -O2 -o check_curl check_curl-check_curl.o  -L. -L/lib -L/nix/store/f949yzdarws6cb6ma88457g88979ijmk-curl-7.81.0/lib /nix/store/f949yzdarws6cb6ma88457g88979ijmk-curl-7.81.0/lib/libcurl.so libnpcommon.a ../lib/libmonitoringplug.a ../gl/libgnu.a -lresolv -lssl -lcrypto -luriparser -L/usr/lib -L/usr/lib64 -L/usr/lib/x86_64-linux-gnu -L/usr/lib/i686-linux-gnu picohttpparser/libpicohttpparser.a -lpthread -ldl -pthread -Wl,-rpath -Wl,/nix/store/f949yzdarws6cb6ma88457g88979ijmk-curl-7.81.0/lib -Wl,-rpath -Wl,/nix/store/f949yzdarws6cb6ma88457g88979ijmk-curl-7.81.0/lib
       > /nix/store/y6dls1ppgq55mqx6l9k84nb6mg2s0ls9-aarch64-unknown-linux-gnu-binutils-2.35.2/bin/aarch64-unknown-linux-gnu-ld: /nix/store/f949yzdarws6cb6ma88457g88979ijmk-curl-7.81.0/lib/libcurl.so: error adding symbols: file in wrong format
       > collect2: error: ld returned 1 exit status
       > make[3]: *** [Makefile:2075: check_curl] Error 1
       > make[3]: Leaving directory '/build/source/plugins'
       > make[2]: *** [Makefile:2365: all-recursive] Error 1
       > make[2]: Leaving directory '/build/source/plugins'
       > make[1]: *** [Makefile:1544: all-recursive] Error 1
       > make[1]: Leaving directory '/build/source'
       > make: *** [Makefile:1472: all] Error 2
       For full logs, run 'nix log /nix/store/6zjzmqffs20a2idyr9f2ksaxwhqkpcd2-monitoring-plugins-aarch64-unknown-linux-gnu-2.3.0.drv'.
```
After a rebase the same issue occured:
```
monitoring-plugins-aarch64-unknown-linux-gnu> /nix/store/dk972776k40nr6dvpjrqm7a9ycg9acx2-aarch64-unknown-linux-gnu-binutils-2.38/bin/aarch64-unknown-linux-gnu-ld: /nix/store/66fiwpn4v11v61ffyv3114kzzgybiagv-curl-7.82.0/lib/libcurl.so: error adding symbols: file in wrong format
```
