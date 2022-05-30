From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqalculate, qalculate-gtk: 4.1.1 -> 4.2.0
Date: Mon, 30 May 2022 14:34:18 +0000
Message-ID: <174586.c1141229207@nixpkgs.nixlore.dev>
In-Reply-To: <174586@nixpkgs.nixlore.dev>
References: <174586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174586#issuecomment-1141229207
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think OfBorg never makes CI red, maybe because for many packages it runs into timeouts or something. I'm not even sure if I've ever seen nixpkgs CI red.

Anyway, the interesting part of config.log is probably
```
configure:6828: checking whether the C compiler works
configure:6850: aarch64-unknown-linux-gnu-gcc -g -O2   conftest.c  >&5
/nix/store/mskx817hz1irhv9q0b6lvdaqbwimv4fp-binutils-2.38/bin/ld: cannot find crt1.o: No such file or directory
/nix/store/mskx817hz1irhv9q0b6lvdaqbwimv4fp-binutils-2.38/bin/ld: cannot find crti.o: No such file or directory
collect2: error: ld returned 1 exit status
configure:6854: $? = 1
configure:6894: result: no
configure: failed program was:
| /* confdefs.h */
| #define PACKAGE_NAME "libqalculate"
| #define PACKAGE_TARNAME "libqalculate"
| #define PACKAGE_VERSION "4.2.0"
| #define PACKAGE_STRING "libqalculate 4.2.0"
| #define PACKAGE_BUGREPORT ""
| #define PACKAGE_URL ""
| #define PACKAGE "libqalculate"
| #define VERSION "4.2.0"
| /* end confdefs.h.  */
| 
| int
| main (void)
| {
| 
|   ;
|   return 0;
| }
configure:6899: error: in `/build/source':
configure:6901: error: C compiler cannot create executables
See `config.log' for more details
```
