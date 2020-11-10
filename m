From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsStatic.dbus does not compile with x11Support = true
Date: Tue, 10 Nov 2020 06:55:39 +0000
Message-ID: <103279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103279
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

(note that this requires a fixed libX11 as described here: https://github.com/NixOS/nixpkgs/pull/103278)

`pkgsStatic.dbus` fails to compile with X11 support

It fails to detect X11 (configure log: https://gist.github.com/expipiplus1/87201bd0f57325541a365ebf378415cc),

however we still insist on X11_AUTOLAUNCH support. The comment on setting that is outdated, and it does require X11 support,
```
  # Enable X11 autolaunch support in libdbus. This doesn't actually depend on X11
  # (it just execs dbus-launch in dbus.tools), contrary to what the configure script demands.
  # problems building without x11Support so disabled in that case for now
  NIX_CFLAGS_COMPILE = lib.optionalString x11Support "-DDBUS_ENABLE_X11_AUTOLAUNCH=1";
```
In `dbus-launch.c` use of `xdisplay` is guarded by `#ifdef DBUS_ENABLE_X11_AUTOLAUNCH`, however the declaration of `xdisplay` is guarded by `#ifdef DBUS_BUILD_X11`. (Perhaps it's sensible to declare `xdisplay` when either of these are declared, probably).

**To Reproduce**

`nix-build -A pkgsStatic.dbus`
```
❯ nb -A pkgsStatic.dbus
these derivations will be built:
  /nix/store/nm8lgkj8vq4jbbajigsw17wrjbrjimfc-dbus-1.12.20-x86_64-unknown-linux-musl.drv
...
checking for X... no
...

                    D-Bus 1.12.20
                  ==============

        prefix:                   /nix/store/xj5lfrx89v97p0mgf3v7ymssjdd8ybz6-dbus-1.12.20-x86_64-unknown-linux-musl
        exec_prefix:              ${prefix}
        libdir:                   /nix/store/s1048h4lqgpv22x933a114m3z9wf4vxd-dbus-1.12.20-x86_64-unknown-linux-musl-lib/lib
        libexecdir:               /nix/store/xj5lfrx89v97p0mgf3v7ymssjdd8ybz6-dbus-1.12.20-x86_64-unknown-linux-musl/libexec
        bindir:                   /nix/store/xj5lfrx89v97p0mgf3v7ymssjdd8ybz6-dbus-1.12.20-x86_64-unknown-linux-musl/bin
        sysconfdir:               /etc
        localstatedir:            /var
        runstatedir:              /run
        datadir:                  /etc
        source code location:     .
        compiler:                 x86_64-unknown-linux-musl-gcc
        cflags:                   -fno-strict-aliasing -fno-common -Wnested-externs -Wmissing-prototypes -Wstrict-prototypes -Wdeclaration-after-statement -Wimplicit-function-declaration -Wold-style-definition -Wjump-misses-init -Wall -Wextra -Wundef -Wwrite-strings -Wpointer-arith -Wmissing-declarations -Wredundant-decls -Wno-unused-parameter -Wno-missing-field-initializers -Wformat=2 -Wcast-align -Wformat-nonliteral -Wformat-security -Wsign-compare -Wstrict-aliasing -Wshadow -Winline -Wpacked -Wmissing-format-attribute -Wmissing-noreturn -Winit-self -Wmissing-include-dirs -Wunused-but-set-variable -Warray-bounds -Wreturn-type -Wswitch-enum -Wswitch-default -Wduplicated-cond -Wduplicated-branches -Wlogical-op -Wrestrict -Wnull-dereference -Wdouble-promotion -Wchar-subscripts -Wfloat-equal -Wpointer-sign -Wno-deprecated-declarations -Wno-cast-function-type -Wno-unused-label -Wno-error=unused-parameter -Wno-error=missing-field-initializers -Wno-error=deprecated-declarations -Wno-error=cast-function-type -Wno-error=unused-label
        cppflags:
        cxxflags:                 -fno-strict-aliasing -Wall -Wextra -Wundef -Wwrite-strings -Wpointer-arith -Wmissing-declarations -Wredundant-decls -Wno-unused-parameter -Wno-missing-field-initializers -Wformat=2 -Wcast-align -Wformat-nonliteral -Wformat-security -Wsign-compare -Wstrict-aliasing -Wshadow -Winline -Wpacked -Wmissing-format-attribute -Wmissing-noreturn -Winit-self -Wmissing-include-dirs -Wunused-but-set-variable -Warray-bounds -Wreturn-type -Wno-overloaded-virtual -Wswitch-enum -Wswitch-default -Wchar-subscripts -Wfloat-equal -Wno-deprecated-declarations -Wno-cast-function-type -Wno-unused-label -Wno-error=unused-parameter -Wno-error=missing-field-initializers -Wno-error=overloaded-virtual -Wno-error=deprecated-declarations -Wno-error=cast-function-type -Wno-error=unused-label
        ldflags:                  -Wl,--no-as-needed
        64-bit int:               long
        32-bit int:               int
        16-bit int:               short
        Doxygen:                  no
        xmlto:                    /nix/store/8rs8ra4n06vzhigqy2zps6lb031hbfgj-xmlto-0.0.28/bin/xmlto
        ducktype:                 no
        yelp-build:               no

        Rebuilding generated files: yes
        gcc coverage profiling:   no
        Building embedded tests:  no
        Building modular tests:   auto
            - with GLib:          no
        Installing tests:         no
        Building verbose mode:    no
        Building assertions:      no
        Building checks:          yes
        Building bus stats API:   yes
        Building SELinux support: no
        Building AppArmor support: no
        Building inotify support: yes
        Building kqueue support:  no
        Building systemd support: no
        Building X11 code:        no
        Building Doxygen docs:    no
        Building Ducktype docs:   no
        Building XML docs:        yes
        Building launchd support: no
        System bus socket:        /run/dbus/system_bus_socket
        System bus address:       unix:path=/run/dbus/system_bus_socket
        System bus PID file:      /run/dbus/pid
        Session bus listens on:   unix:tmpdir=/tmp
        Session clients connect to: autolaunch:
        pam_console auth dir:     (none)
        Console owner file:       no
        Console owner file path:
        System bus user:          messagebus
        Session bus services dir: /etc/dbus-1/services
        'make check' socket dir:  /build


building
...
dbus-launch.c: In function 'main':
dbus-launch.c:1377:11: error: 'xdisplay' undeclared (first use in this function)
 1377 |       if (xdisplay != NULL)
      |           ^~~~~~~~
dbus-launch.c:1377:11: note: each undeclared identifier is reported only once for each function it appears in
dbus-launch.c:1382:18: warning: implicit declaration of function 'x11_save_address' [-Wimplicit-function-declaration]
 1382 |           ret2 = x11_save_address (bus_address, bus_pid, &wid);
      |                  ^~~~~~~~~~~~~~~~
dbus-launch.c:1382:18: warning: nested extern declaration of 'x11_save_address' [-Wnested-externs]
dbus-launch.c:1390:23: warning: implicit declaration of function 'x11_get_address' [-Wimplicit-function-declaration]
 1390 |                   if (x11_get_address (&address, &bus_pid, &wid)
      |                       ^~~~~~~~~~~~~~~
dbus-launch.c:1390:23: warning: nested extern declaration of 'x11_get_address' [-Wnested-externs]
dbus-launch.c:844:13: warning: unused variable 'error' [-Wunused-variable]
  844 |   DBusError error = DBUS_ERROR_INIT;
      |             ^~~~~
In file included from ../dbus/dbus-sysdeps.h:82,
                 from ../dbus/dbus-internals.h:33,
                 from dbus-run-session.c:40:
/nix/store/m6lh77b8wvaldbir2vwzfckrn7gwibx2-x86_64-unknown-linux-musl-stage-final-gcc-debug-9.3.0/x86_64-unknown-linux-musl/sys-include/sys/poll.h:1:2: warning: #warning redirecting incorrect #include <sys/poll.h> to <poll.h> [-Wcpp]
    1 | #warning redirecting incorrect #include <sys/poll.h> to <poll.h>
      |  ^~~~~~~
make[2]: *** [Makefile:846: dbus_launch-dbus-launch.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: Leaving directory '/build/dbus-1.12.20/tools'
make[1]: *** [Makefile:706: all-recursive] Error 1
make[1]: Leaving directory '/build/dbus-1.12.20'
make: *** [Makefile:573: all] Error 2
builder for '/nix/store/nm8lgkj8vq4jbbajigsw17wrjbrjimfc-dbus-1.12.20-x86_64-unknown-linux-musl.drv' failed with exit code 2
error: build of '/nix/store/nm8lgkj8vq4jbbajigsw17wrjbrjimfc-dbus-1.12.20-x86_64-unknown-linux-musl.drv' failed
```
**Notify maintainers**

@worldofpeace

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- pkgsStatic.dbus
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103279
