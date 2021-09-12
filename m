From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine{Unstable,Staging}: 6.16 -> 6.17
Date: Sun, 12 Sep 2021 16:43:31 +0000
Message-ID: <137511.c917669640@nixpkgs.nixlore.dev>
In-Reply-To: <137511@nixpkgs.nixlore.dev>
References: <137511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137511#issuecomment-917669640
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'm in the middle of running `nixpkgs-review` and two of the staging builds failed for me:
```
> nix log /nix/store/8gs0m94q3j332f9kmcxfllsxy8dlb7l9-wine-wow-6.17-staging.drv
rm -f dlls/adsiid/libadsiid.a && ar rc dlls/adsiid/libadsiid.a dlls/adsiid/adsiid.o && ranlib dlls/adsiid/libadsiid.a
tools/winegcc/winegcc -o dlls/ntdll/ntdll.so --wine-objdir . -m64 -fPIC -fasynchronous-unwind-tables -munix -shared \
  -nodefaultlibs dlls/ntdll/unix/cdrom.o dlls/ntdll/unix/debug.o dlls/ntdll/unix/env.o \
  dlls/ntdll/unix/esync.o dlls/ntdll/unix/file.o dlls/ntdll/unix/loader.o \
  dlls/ntdll/unix/loadorder.o dlls/ntdll/unix/process.o dlls/ntdll/unix/registry.o \
  dlls/ntdll/unix/security.o dlls/ntdll/unix/serial.o dlls/ntdll/unix/server.o \
  dlls/ntdll/unix/signal_arm.o dlls/ntdll/unix/signal_arm64.o dlls/ntdll/unix/signal_i386.o \
  dlls/ntdll/unix/signal_x86_64.o dlls/ntdll/unix/socket.o dlls/ntdll/unix/sync.o \
  dlls/ntdll/unix/system.o dlls/ntdll/unix/tape.o dlls/ntdll/unix/thread.o dlls/ntdll/unix/virtual.o \
  dlls/ntdll/unix/version.o libs/port/libwine_port.a dlls/winecrt0/libwinecrt0.a \
  -Wl,--subsystem,unixlib -lrt -lpthread -ldl
winegcc: ./tools/winebuild/winebuild failed
make: *** [Makefile:156494: dlls/ntdll/ntdll.so] Error 2
```

```
> nix log /nix/store/vyxnm364ds5mgbgjz6ds4xzzqzd0z300-wine-6.17-staging.drv
rm -f dlls/adsiid/libadsiid.a && ar rc dlls/adsiid/libadsiid.a dlls/adsiid/adsiid.o && ranlib dlls/adsiid/libadsiid.a
tools/winegcc/winegcc -o dlls/ntdll/ntdll.so --wine-objdir . -fno-PIC -Wl,-z,notext -fasynchronous-unwind-tables \
  -munix -shared -nodefaultlibs dlls/ntdll/unix/cdrom.o dlls/ntdll/unix/debug.o \
  dlls/ntdll/unix/env.o dlls/ntdll/unix/esync.o dlls/ntdll/unix/file.o dlls/ntdll/unix/loader.o \
  dlls/ntdll/unix/loadorder.o dlls/ntdll/unix/process.o dlls/ntdll/unix/registry.o \
  dlls/ntdll/unix/security.o dlls/ntdll/unix/serial.o dlls/ntdll/unix/server.o \
  dlls/ntdll/unix/signal_arm.o dlls/ntdll/unix/signal_arm64.o dlls/ntdll/unix/signal_i386.o \
  dlls/ntdll/unix/signal_x86_64.o dlls/ntdll/unix/socket.o dlls/ntdll/unix/sync.o \
  dlls/ntdll/unix/system.o dlls/ntdll/unix/tape.o dlls/ntdll/unix/thread.o dlls/ntdll/unix/virtual.o \
  dlls/ntdll/unix/version.o libs/port/libwine_port.a dlls/winecrt0/libwinecrt0.a \
  -Wl,--subsystem,unixlib -lrt -lpthread -ldl
winegcc: ./tools/winebuild/winebuild failed
make: *** [Makefile:97699: dlls/ntdll/ntdll.so] Error 2
```
