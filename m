From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] powerpc64*: use --with-long-double-format=ieee
Date: Tue, 26 Apr 2022 01:31:27 +0000
Message-ID: <170215.c1109203395@nixpkgs.nixlore.dev>
In-Reply-To: <170215@nixpkgs.nixlore.dev>
References: <170215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170215#issuecomment-1109203395
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the compile error you get when you try to build `pkgsMusl.<anything>` on `powerpc64le` right now:
```
/nix/store/q5395a3hzik4qlihdsxs6jahm05c87wf-powerpc64le-unknown-linux-musl-binutils-2.35.2/bin/powerpc64le-unknown-linux-musl-ld: /nix/store/cjqjdnz7d48bs7zsn95p4cz1mfmnjids-musl-static-powerpc64le-unknown-linux-musl-1.2.2/lib/libc.a(wcstod.lo) uses 64-bit long double, /nix/store/zbc6hy7xckak7j03vpqn4gm9pdqfhin2-powerpc64le-unknown-linux-musl-stage-final-gcc-10.3.0/lib/gcc/powerpc64le-unknown-linux-musl/10.3.0/libgcc.a(_multc3.o) uses 128-bit long double
/nix/store/q5395a3hzik4qlihdsxs6jahm05c87wf-powerpc64le-unknown-linux-musl-binutils-2.35.2/bin/powerpc64le-unknown-linux-musl-ld: failed to merge target specific data of file /nix/store/cjqjdnz7d48bs7zsn95p4cz1mfmnjids-musl-static-powerpc64le-unknown-linux-musl-1.2.2/lib/libc.a(wcstod.lo)
/nix/store/q5395a3hzik4qlihdsxs6jahm05c87wf-powerpc64le-unknown-linux-musl-binutils-2.35.2/bin/powerpc64le-unknown-linux-musl-ld: /nix/store/cjqjdnz7d48bs7zsn95p4cz1mfmnjids-musl-static-powerpc64le-unknown-linux-musl-1.2.2/lib/libc.a(difftime.lo) uses 64-bit long double, /nix/store/zbc6hy7xckak7j03vpqn4gm9pdqfhin2-powerpc64le-unknown-linux-musl-stage-final-gcc-10.3.0/lib/gcc/powerpc64le-unknown-linux-musl/10.3.0/libgcc.a(_multc3.o) uses 128-bit long double
/nix/store/q5395a3hzik4qlihdsxs6jahm05c87wf-powerpc64le-unknown-linux-musl-binutils-2.35.2/bin/powerpc64le-unknown-linux-musl-ld: failed to merge target specific data of file /nix/store/cjqjdnz7d48bs7zsn95p4cz1mfmnjids-musl-static-powerpc64le-unknown-linux-musl-1.2.2/lib/libc.a(difftime.lo)
collect2: error: ld returned 1 exit status
configure:4409: $? = 1
configure:4449: result: no
configure: failed program was:
| /* confdefs.h */
| #define PACKAGE_NAME "audit"
| #define PACKAGE_TARNAME "audit"
| #define PACKAGE_VERSION "2.8.5"
| #define PACKAGE_STRING "audit 2.8.5"
| #define PACKAGE_BUGREPORT ""
| #define PACKAGE_URL ""
| #define PACKAGE "audit"
| #define VERSION "2.8.5"
| /* end confdefs.h.  */
|
| int
| main (void)
| {
|
|   ;
|   return 0;
| }
configure:4454: error: in `/tmp/nix-build-audit-static-powerpc64le-unknown-linux-musl-2.8.5.drv-1/audit-2.8.5':
configure:4456: error: C compiler cannot create executables
See `config.log' for more details
```
The important part is:

/nix/store/q5395a3hzik4qlihdsxs6jahm05c87wf-powerpc64le-unknown-linux-musl-binutils-2.35.2/bin/powerpc64le-unknown-linux-musl-ld: /nix/store/cjqjdnz7d48bs7zsn95p4cz1mfmnjids-musl-static-powerpc64le-unknown-linux-musl-1.2.2/lib/libc.a(wcstod.lo) uses 64-bit long double, /nix/store/zbc6hy7xckak7j03vpqn4gm9pdqfhin2-powerpc64le-unknown-linux-musl-stage-final-gcc-10.3.0/lib/gcc/powerpc64le-unknown-linux-musl/10.3.0/libgcc.a(_multc3.o) uses 128-bit long double

Note that you get this even when `powerpc64le-unknown-linux-musl-stage-final-gcc-10.3.0` is configured with `--with-long-double-64`.
