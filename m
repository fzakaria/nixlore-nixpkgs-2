From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Migrate from glibc's libcrypt to libxcrypt
Date: Tue, 27 Sep 2022 13:45:44 +0000
Message-ID: <181764.rc981267615@nixpkgs.nixlore.dev>
In-Reply-To: <181764.patch.728c97f88adf@nixpkgs.nixlore.dev>
References: <181764@nixpkgs.nixlore.dev> <181764.patch.728c97f88adf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181764#discussion_r981267615
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ppp/default.nix b/pkgs/tools/networking/ppp/default.nix
> @@ -48,6 +51,8 @@ stdenv.mkDerivation rec {
>      "CC=${stdenv.cc.targetPrefix}cc"
>    ];
>  
> +  NIX_LDFLAGS = "-lcrypt";

Without this the build would fail to link. Not sure if this is the proper way to workaround this.

```
ppp> cc -O2 -g -pipe -DHAVE_PATHS_H -DIPX_CHANGE -DHAVE_MMAP -pipe -I../include '-DDESTDIR="/nix/store/l0gbyq4xxzc053bswl9slcp7j0hnc3d6-ppp-2.4.9"' -DCHAPMS=1 -DMPPE=1 -DUSE_EAPTLS=1 -DHAS_SHADOW -I/nix/store/0yy468mw8yijm5p7y3gjk8wyf7qzh4g4-openssl-3.0.5-dev/include/openssl -DHAVE_MULTILINK -DUSE_TDB=1 -DPLUGIN -DPPP_FILTER -DINET6=1 -DMAXOCTETS  -Wl,-E -o pppd main.o magic.o fsm.o lcp.o ipcp.o upap.o chap-new.o md5.o ccp.o ecp.o auth.o options.o demand.o utils.o sys-linux.o ipxcp.o tty.o eap.o chap-md5.o session.o md4.o chap_ms.o sha1.o eap-tls.o pppcrypt.o multilink.o tdb.o spinlock.o ipv6cp.o eui64.o -lrt -lssl -lcrypto -ldl -lpcap
ppp> /nix/store/c5d4jq7mjsh8bkhy67k8mxsybj5r7p3x-binutils-2.38/bin/ld: auth.o: in function `check_passwd':
ppp> /build/source/pppd/auth.c:1515: undefined reference to `crypt'
ppp> /nix/store/c5d4jq7mjsh8bkhy67k8mxsybj5r7p3x-binutils-2.38/bin/ld: session.o: in function `session_start':
ppp> /build/source/pppd/session.c:346: undefined reference to `crypt'
ppp> collect2: error: ld returned 1 exit status
```
