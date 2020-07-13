From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nss: 3.52.1 -> 3.54
Date: Mon, 13 Jul 2020 02:24:43 +0000
Message-ID: <91746.c657324780@nixpkgs.nixlore.dev>
In-Reply-To: <91746@nixpkgs.nixlore.dev>
References: <91746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91746#issuecomment-657324780
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cross gets broken by this PR disappointed I tried usual x86_64 -> armv7l. First issue with wrong python2 is fixed by switching to `buildPackages.python2`. After that it won't work due to the build system passing -m64 to the compiler.

Yeah, turns out I didn't remember how nixpkgs uses "host"…

It still fails like this, though:
```
  [287/833] if [ ! -e /nix/store/bp86d2msz2bl7m3l9mad4p1i4smkkrb8-nss-3.54-armv6l-unknown-linux-gnueabihf/lib/libfreebl3.so -o ! -e /nix/store/bp86d2msz2bl7m3l9mad4p1i4smkkrb8-nss-3.54-armv6l-unknown-linux-gnueabihf/lib/libfreebl3.so.TOC ]; then armv6l-unknown-linux-gnueabihf-gcc -shared -Wl,--version-script,obj/lib/f
reebl/freebl3.gen/out.freebl_hash.def -Wl,--gc-sections -Wl,-z,defs -z noexecstack -o /nix/store/bp86d2msz2bl7m3l9mad4p1i4smkkrb8-nss-3.54-armv6l-unknown-linux-gnueabihf/lib/libfreebl3.so -Wl,-soname=libfreebl3.so @/nix/store/bp86d2msz2bl7m3l9mad4p1i4smkkrb8-nss-3.54-armv6l-unknown-linux-gnueabihf/lib/libfreebl3.so.rs
p && { armv6l-unknown-linux-gnueabihf-readelf -d /nix/store/bp86d2msz2bl7m3l9mad4p1i4smkkrb8-nss-3.54-armv6l-unknown-linux-gnueabihf/lib/libfreebl3.so | grep SONAME ; armv6l-unknown-linux-gnueabihf-nm -gD -f p /nix/store/bp86d2msz2bl7m3l9mad4p1i4smkkrb8-nss-3.54-armv6l-unknown-linux-gnueabihf/lib/libfreebl3.so | cut -
f1-2 -d' '; } > /nix/store/bp86d2msz2bl7m3l9mad4p1i4smkkrb8-nss-3.54-armv6l-unknown-linux-gnueabihf/lib/libfreebl3.so.TOC; else armv6l-unknown-linux-gnueabihf-gcc -shared -Wl,--version-script,obj/lib/freebl/freebl3.gen/out.freebl_hash.def -Wl,--gc-sections -Wl,-z,defs -z noexecstack -o /nix/store/bp86d2msz2bl7m3l9mad4
p1i4smkkrb8-nss-3.54-armv6l-unknown-linux-gnueabihf/lib/libfreebl3.so -Wl,-soname=libfreebl3.so @/nix/store/bp86d2msz2bl7m3l9mad4p1i4smkkrb8-nss-3.54-armv6l-unknown-linux-gnueabihf/lib/libfreebl3.so.rsp && { armv6l-unknown-linux-gnueabihf-readelf -d /nix/store/bp86d2msz2bl7m3l9mad4p1i4smkkrb8-nss-3.54-armv6l-unknown-l
inux-gnueabihf/lib/libfreebl3.so | grep SONAME ; armv6l-unknown-linux-gnueabihf-nm -gD -f p /nix/store/bp86d2msz2bl7m3l9mad4p1i4smkkrb8-nss-3.54-armv6l-unknown-linux-gnueabihf/lib/libfreebl3.so | cut -f1-2 -d' '; } > /nix/store/bp86d2msz2bl7m3l9mad4p1i4smkkrb8-nss-3.54-armv6l-unknown-linux-gnueabihf/lib/libfreebl3.so.
tmp && if ! cmp -s /nix/store/bp86d2msz2bl7m3l9mad4p1i4smkkrb8-nss-3.54-armv6l-unknown-linux-gnueabihf/lib/libfreebl3.so.tmp /nix/store/bp86d2msz2bl7m3l9mad4p1i4smkkrb8-nss-3.54-armv6l-unknown-linux-gnueabihf/lib/libfreebl3.so.TOC; then mv /nix/store/bp86d2msz2bl7m3l9mad4p1i4smkkrb8-nss-3.54-armv6l-unknown-linux-gnuea
bihf/lib/libfreebl3.so.tmp /nix/store/bp86d2msz2bl7m3l9mad4p1i4smkkrb8-nss-3.54-armv6l-unknown-linux-gnueabihf/lib/libfreebl3.so.TOC ; fi; fi
  FAILED: /nix/store/bp86d2msz2bl7m3l9mad4p1i4smkkrb8-nss-3.54-armv6l-unknown-linux-gnueabihf/lib/libfreebl3.so /nix/store/bp86d2msz2bl7m3l9mad4p1i4smkkrb8-nss-3.54-armv6l-unknown-linux-gnueabihf/lib/libfreebl3.so.TOC 
  if [ ! -e /nix/store/bp86d2msz2bl7m3l9mad4p1i4smkkrb8-nss-3.54-armv6l-unknown-linux-gnueabihf/lib/libfreebl3.so -o ! -e /nix/store/bp86d2msz2bl7m3l9mad4p1i4smkkrb8-nss-3.54-armv6l-unknown-linux-gnueabihf/lib/libfreebl3.so.TOC ]; then armv6l-unknown-linux-gnueabihf-gcc -shared -Wl,--version-script,obj/lib/freebl/free
bl3.gen/out.freebl_hash.def -Wl,--gc-sections -Wl,-z,defs -z noexecstack -o /nix/store/bp86d2msz2bl7m3l9mad4p1i4smkkrb8-nss-3.54-armv6l-unknown-linux-gnueabihf/lib/libfreebl3.so -Wl,-soname=libfreebl3.so @/nix/store/bp86d2msz2bl7m3l9mad4p1i4smkkrb8-nss-3.54-armv6l-unknown-linux-gnueabihf/lib/libfreebl3.so.rsp && { arm
v6l-unknown-linux-gnueabihf-readelf -d /nix/store/bp86d2msz2bl7m3l9mad4p1i4smkkrb8-nss-3.54-armv6l-unknown-linux-gnueabihf/lib/libfreebl3.so | grep SONAME ; armv6l-unknown-linux-gnueabihf-nm -gD -f p /nix/store/bp86d2msz2bl7m3l9mad4p1i4smkkrb8-nss-3.54-armv6l-unknown-linux-gnueabihf/lib/libfreebl3.so | cut -f1-2 -d' '
; } > /nix/store/bp86d2msz2bl7m3l9mad4p1i4smkkrb8-nss-3.54-armv6l-unknown-linux-gnueabihf/lib/libfreebl3.so.TOC; else armv6l-unknown-linux-gnueabihf-gcc -shared -Wl,--version-script,obj/lib/freebl/freebl3.gen/out.freebl_hash.def -Wl,--gc-sections -Wl,-z,defs -z noexecstack -o /nix/store/bp86d2msz2bl7m3l9mad4p1i4smkkrb
8-nss-3.54-armv6l-unknown-linux-gnueabihf/lib/libfreebl3.so -Wl,-soname=libfreebl3.so @/nix/store/bp86d2msz2bl7m3l9mad4p1i4smkkrb8-nss-3.54-armv6l-unknown-linux-gnueabihf/lib/libfreebl3.so.rsp && { armv6l-unknown-linux-gnueabihf-readelf -d /nix/store/bp86d2msz2bl7m3l9mad4p1i4smkkrb8-nss-3.54-armv6l-unknown-linux-gnuea
bihf/lib/libfreebl3.so | grep SONAME ; armv6l-unknown-linux-gnueabihf-nm -gD -f p /nix/store/bp86d2msz2bl7m3l9mad4p1i4smkkrb8-nss-3.54-armv6l-unknown-linux-gnueabihf/lib/libfreebl3.so | cut -f1-2 -d' '; } > /nix/store/bp86d2msz2bl7m3l9mad4p1i4smkkrb8-nss-3.54-armv6l-unknown-linux-gnueabihf/lib/libfreebl3.so.tmp && if 
! cmp -s /nix/store/bp86d2msz2bl7m3l9mad4p1i4smkkrb8-nss-3.54-armv6l-unknown-linux-gnueabihf/lib/libfreebl3.so.tmp /nix/store/bp86d2msz2bl7m3l9mad4p1i4smkkrb8-nss-3.54-armv6l-unknown-linux-gnueabihf/lib/libfreebl3.so.TOC; then mv /nix/store/bp86d2msz2bl7m3l9mad4p1i4smkkrb8-nss-3.54-armv6l-unknown-linux-gnueabihf/lib/l
ibfreebl3.so.tmp /nix/store/bp86d2msz2bl7m3l9mad4p1i4smkkrb8-nss-3.54-armv6l-unknown-linux-gnueabihf/lib/libfreebl3.so.TOC ; fi; fi                                                                                                                                                                                            
  /nix/store/357bnhz05gbfvhih538fx19f7hbx76h3-armv6l-unknown-linux-gnueabihf-binutils-2.31.1/bin/armv6l-unknown-linux-gnueabihf-ld:obj/lib/freebl/freebl3.gen/out.freebl_hash.def:0: syntax error in VERSION script                                                                                                            
  collect2: error: ld returned 1 exit status                                                                                                                                                                                                                                                                                   
  ninja: build stopped: subcommand failed.                                                                                                                                                                                                                                                                                     
```
