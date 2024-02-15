From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrootd: fix plugin location using RPATH
Date: Thu, 15 Feb 2024 19:54:00 +0000
Message-ID: <200830.c1947168840@nixpkgs.nixlore.dev>
In-Reply-To: <200830@nixpkgs.nixlore.dev>
References: <200830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200830#issuecomment-1947168840
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
# readelf -d /nix/store/c01mwq8kij00iglcd5irmjpcnrwx68zd-xrootd-5.6.6/lib/libXrdCl.so.3 | grep RUNPATH
 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/c01mwq8kij00iglcd5irmjpcnrwx68zd-xrootd-5.6.6/lib:/nix/store/h24v1xs4i9l3k18ygxvs62361rl77804-openssl-3.0.13/lib:/nix/store/ilr7br1ck7i6wcgfkynwpnjp7n964h38-zlib-1.3.1/lib:/nix/store/q9snqijfg4v4pjfabspysxszd25w4lcn-util-linux-minimal-2.39.3-lib/lib:/nix/store/cyrrf49i2hm1w7vn2j945ic3rrzgxbqs-glibc-2.38-44/lib:/nix/store/1s98ricsglmfjjqkfnpvywnip5z7gp9q-gcc-13.2.0-lib/lib]
```
but `LD_DEBUG=libs` gives
```
...
    160257:	
    160257:	find library=libXrdSec-5.so [0]; searching
    160257:	search path=/nix/store/h24v1xs4i9l3k18ygxvs62361rl77804-openssl-3.0.13/lib:/nix/store/m0nicpa4d724rljadlmw1m3qv0ja4syy-systemd-255.2/lib		(RUNPATH from file /nix/store/c01mwq8kij00iglcd5irmjpcnrwx68zd-xrootd-5.6.6/lib/libXrdCl.so.3)
    160257:	 trying file=/nix/store/h24v1xs4i9l3k18ygxvs62361rl77804-openssl-3.0.13/lib/libXrdSec-5.so
    160257:	 trying file=/nix/store/m0nicpa4d724rljadlmw1m3qv0ja4syy-systemd-255.2/lib/libXrdSec-5.so
    160257:	search path=/nix/store/cyrrf49i2hm1w7vn2j945ic3rrzgxbqs-glibc-2.38-44/lib		(system search path)
    160257:	 trying file=/nix/store/cyrrf49i2hm1w7vn2j945ic3rrzgxbqs-glibc-2.38-44/lib/libXrdSec-5.so
    160257:	search path=/nix/store/1s98ricsglmfjjqkfnpvywnip5z7gp9q-gcc-13.2.0-lib/lib		(RUNPATH from file python3)
    160257:	 trying file=/nix/store/1s98ricsglmfjjqkfnpvywnip5z7gp9q-gcc-13.2.0-lib/lib/libXrdSec-5.so
    160257:	search cache=/nix/store/cyrrf49i2hm1w7vn2j945ic3rrzgxbqs-glibc-2.38-44/etc/ld.so.cache
    160257:	search path=/nix/store/cyrrf49i2hm1w7vn2j945ic3rrzgxbqs-glibc-2.38-44/lib:/nix/store/f5my15qww10swmf66ns13l24yp6j5dmq-xgcc-13.2.0-libgcc/lib		(system search path)
    160257:	 trying file=/nix/store/cyrrf49i2hm1w7vn2j945ic3rrzgxbqs-glibc-2.38-44/lib/libXrdSec-5.so
    160257:	 trying file=/nix/store/f5my15qww10swmf66ns13l24yp6j5dmq-xgcc-13.2.0-libgcc/lib/libXrdSec-5.so
    160257:	
(<status: 3, code: 204, errno: 0, message: '[FATAL] Auth failed: Could not load authentication handler.', shellcode: 52, error: True, fatal: True, ok: False>, None)
    160257:	
...
```
