From: "JBetz" <JBetz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: portaudio build fails when cross-compiling with MinGW-w64 for Windows
Date: Fri, 27 Jan 2023 00:48:07 +0000
Message-ID: <212870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212870
X-GitHub-Login: JBetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross-compilation fails when nix tries to build `alsa-lib` when it tries including the Linux system file `<sys/ioctl.h>`.

I'll try to fix but will need some direction. I looked through portaudio audio documentation but wasn't able to find any configuration flags for disabling `alsa`. I'm not sure that's even the right approach. It seems like `portaudio`'s build script isn't even aware that it's supposed to be compiling for Windows.
```make[1]: Entering directory '/build/alsa-lib-1.2.7.2/src'
Making all in control
make[2]: Entering directory '/build/alsa-lib-1.2.7.2/src/control'
  CC       cards.lo
  CC       tlv.lo
checking for sys/timerfd.h... yes
cards.c:34:10: fatal error: sys/ioctl.h: No such file or directory
   34 | #include <sys/ioctl.h>
      |          ^~~~~~~~~~~~~
compilation terminated.
checking for sys/timers.h... no
make[2]: *** [Makefile:419: cards.lo] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from control_local.h:22,
                 from tlv.c:36:
../../include/local.h:47:2: error: #error Header defining endianness not defined
   47 | #error Header defining endianness not defined
      |  ^~~~~
In file included from control_local.h:22,
                 from tlv.c:36:
../../include/local.h:50:10: fatal error: poll.h: No such file or directory
   50 | #include <poll.h>
      |          ^~~~~~~~
compilation terminated.
make[2]: *** [Makefile:419: tlv.lo] Error 1
make[2]: Leaving directory '/build/alsa-lib-1.2.7.2/src/control'
make[1]: *** [Makefile:555: all-recursive] Error 1
make[1]: Leaving directory '/build/alsa-lib-1.2.7.2/src'
make: *** [Makefile:405: all-recursive] Error 1
error: builder for '/nix/store/4f4ggwqw2ljk35a8qvvdapk0x695l51q-alsa-lib-x86_64-w64-mingw32-1.2.7.2.drv' failed with exit code 2;
       last 10 log lines:
       >                  from tlv.c:36:
       > ../../include/local.h:50:10: fatal error: poll.h: No such file or directory
       >    50 | #include <poll.h>
       >       |          ^~~~~~~~
       > compilation terminated.
       > make[2]: *** [Makefile:419: tlv.lo] Error 1
       > make[2]: Leaving directory '/build/alsa-lib-1.2.7.2/src/control'
       > make[1]: *** [Makefile:555: all-recursive] Error 1
       > make[1]: Leaving directory '/build/alsa-lib-1.2.7.2/src'
       > make: *** [Makefile:405: all-recursive] Error 1
       For full logs, run 'nix log /nix/store/4f4ggwqw2ljk35a8qvvdapk0x695l51q-alsa-lib-x86_64-w64-mingw32-1.2.7.2.drv'.
error: 1 dependencies of derivation '/nix/store/7ph94hbfxa9i4pxhg75dv9fp53zs0alb-portaudio-x86_64-w64-mingw32-190700_20210406.drv' failed to build
```
Full log output here: https://github.com/JBetz/ensemble/actions/runs/4020299462/jobs/6908064582

Metadata:
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-1031-azure, Ubuntu, 22.04.1 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - nixpkgs: `/nix/store/1rzpd7z7b6wn4m261z6nzh3qvhjrip3b-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/212870
