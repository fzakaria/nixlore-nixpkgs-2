From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monitoring-plugins: Fix cross compilation
Date: Sun, 06 Mar 2022 15:52:55 +0000
Message-ID: <162201.c1059987576@nixpkgs.nixlore.dev>
In-Reply-To: <162201@nixpkgs.nixlore.dev>
References: <162201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162201#issuecomment-1059987576
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fails to compile in `pkgsCross.aarch64-multiplatform` with:
```
libtool: link: aarch64-unknown-linux-gnu-gcc -DNP_VERSION=\"2.3\" -I/nix/store/4phqswdiiysblwffspjqqmc7001g2ybi-curl-7.81.0-dev/include -I/usr/include -I/nix/store/4phqswdiiysblwffspjqqmc7001g2ybi-curl-7.81.0-dev/include -I/usr/include -Ipicohttpparser -g -O2 -o check_curl check_curl-check_curl.o  -L. -L/lib -L/nix/store/f949yzdarws6cb6ma88457g88979ijmk-curl-7.81.0/lib /nix/store/f949yzdarws6cb6ma88457g88979ijmk-curl-7.81.0/lib/libcurl.so libnpcommon.a ../lib/libmonitoringplug.a ../gl/libgnu.a -lresolv -lssl -lcrypto -luriparser -L/usr/lib -L/usr/lib64 -L/usr/lib/x86_64-linux-gnu -L/usr/lib/i686-linux-gnu picohttpparser/libpicohttpparser.a -lpthread -ldl -pthread -Wl,-rpath -Wl,/nix/store/f949yzdarws6cb6ma88457g88979ijmk-curl-7.81.0/lib -Wl,-rpath -Wl,/nix/store/f949yzdarws6cb6ma88457g88979ijmk-curl-7.81.0/lib
/nix/store/y6dls1ppgq55mqx6l9k84nb6mg2s0ls9-aarch64-unknown-linux-gnu-binutils-2.35.2/bin/aarch64-unknown-linux-gnu-ld: /nix/store/f949yzdarws6cb6ma88457g88979ijmk-curl-7.81.0/lib/libcurl.so: error adding symbols: file in wrong format
collect2: error: ld returned 1 exit status
make[3]: *** [Makefile:2075: check_curl] Error 1
make[3]: Leaving directory '/build/source/plugins'
make[2]: *** [Makefile:2365: all-recursive] Error 1
make[2]: Leaving directory '/build/source/plugins'
make[1]: *** [Makefile:1544: all-recursive] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:1472: all] Error 2
```
