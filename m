From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpsd: 3.24 -> 3.25
Date: Fri, 20 Jan 2023 16:44:50 +0000
Message-ID: <211051.c1398650793@nixpkgs.nixlore.dev>
In-Reply-To: <211051@nixpkgs.nixlore.dev>
References: <211051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211051#issuecomment-1398650793
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`alfred` build error:

```
$ nix-build -A alfred
this derivation will be built:
  /nix/store/89p5d024116lxjg4j290kfybxjj8hrn0-alfred-2022.3.drv
building '/nix/store/89p5d024116lxjg4j290kfybxjj8hrn0-alfred-2022.3.drv'...
unpacking sources
unpacking source archive /nix/store/2hz439x7hyhr8jcb4f3ck9g04cxazm2h-alfred-2022.3.tar.gz
source root is alfred-2022.3
setting SOURCE_DATE_EPOCH to timestamp 1668097088 of file alfred-2022.3/vis/vis.h
patching sources
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/pj1hnyxhcsw1krmhnbb9rjvqssbzliw8-bash-5.2-p15/bin/bash PREFIX=/nix/store/v8ahma91d252cq24skdz46f57qiws6xf-alfred-2022.3 PKG_CONFIG=/nix/store/5cip8xpjb9g10nwyzyslxpck3anc4r4h-pkg-config-wrapper-0.29.2/bin/pkg-config
    CC batadv_query.o
    CC batadv_querynl.o
    CC client.o
    CC hash.o
    CC main.o
    CC netlink.o
    CC netsock.o
    CC recv.o
    CC send.o
    CC server.o
server.c: In function 'sync_period_timer':
server.c:402:9: warning: ignoring return value of 'read' declared with attribute 'warn_unused_result' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-result-Wunused-result8;;]
  402 |         read(globals->check_timerfd, &timer_exp, sizeof(timer_exp));
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
server.c: In function 'execute_update_command':
server.c:363:17: warning: ignoring return value of 'system' declared with attribute 'warn_unused_result' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-result-Wunused-result8;;]
  363 |                 system(command);
      |                 ^~~~~~~~~~~~~~~
    CC unix_sock.o
    CC util.o
    LD alfred
make -C vis all
make[1]: Entering directory '/build/alfred-2022.3/vis'
    CC netlink.o
    CC vis.o
    LD batadv-vis
make[1]: Leaving directory '/build/alfred-2022.3/vis'
make -C gpsd all
make[1]: Entering directory '/build/alfred-2022.3/gpsd'
    CC alfred-gpsd.o
In file included from alfred-gpsd.c:9:
alfred-gpsd.h:64:8: error: redefinition of 'struct fixsource_t'
   64 | struct fixsource_t
      |        ^~~~~~~~~~~
In file included from alfred-gpsd.h:23,
                 from alfred-gpsd.c:9:
/nix/store/a1wrxgl130fk7w0qa6iycqi7021nbml7-gpsd-3.25/include/gps.h:2714:8: note: originally defined here
 2714 | struct fixsource_t
      |        ^~~~~~~~~~~
alfred-gpsd.c:221:13: error: conflicting types for 'gpsd_source_spec'; have 'void(const char *, struct fixsource_t *)'
  221 | static void gpsd_source_spec(const char *arg, struct fixsource_t *source)
      |             ^~~~~~~~~~~~~~~~
In file included from alfred-gpsd.h:23,
                 from alfred-gpsd.c:9:
/nix/store/a1wrxgl130fk7w0qa6iycqi7021nbml7-gpsd-3.25/include/gps.h:2900:13: note: previous declaration of 'gpsd_source_spec' with type 'void(const char *, struct fixsource_t *)'
 2900 | extern void gpsd_source_spec(const char *fromstring,
      |             ^~~~~~~~~~~~~~~~
make[1]: *** [Makefile:73: alfred-gpsd.o] Error 1
make[1]: Leaving directory '/build/alfred-2022.3/gpsd'
make: *** [Makefile:153: gpsd-all] Error 2
error: builder for '/nix/store/89p5d024116lxjg4j290kfybxjj8hrn0-alfred-2022.3.drv' failed with exit code 2;
       last 10 log lines:
       >   221 | static void gpsd_source_spec(const char *arg, struct fixsource_t *source)
       >       |             ^~~~~~~~~~~~~~~~
       > In file included from alfred-gpsd.h:23,
       >                  from alfred-gpsd.c:9:
       > /nix/store/a1wrxgl130fk7w0qa6iycqi7021nbml7-gpsd-3.25/include/gps.h:2900:13: note: previous declaration of 'gpsd_source_spec' with type 'void(const char *, struct fixsource_t *)'
       >  2900 | extern void gpsd_source_spec(const char *fromstring,
       >       |             ^~~~~~~~~~~~~~~~
       > make[1]: *** [Makefile:73: alfred-gpsd.o] Error 1
       > make[1]: Leaving directory '/build/alfred-2022.3/gpsd'
       > make: *** [Makefile:153: gpsd-all] Error 2
       For full logs, run 'nix log /nix/store/89p5d024116lxjg4j290kfybxjj8hrn0-alfred-2022.3.drv'.
```
