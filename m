From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fluent-bit: fix build on darwin
Date: Sun, 21 Nov 2021 02:29:37 +0000
Message-ID: <146832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146832
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Motivation for this change

ZHF: #144627 (@NixOS/nixos-release-managers)

#### Things done

- Update `fix-luajit-darwin.patch` to apply to the current version.

- Add a patch to fix compilation of bundled cmetrics on darwin.

    ```
     [ 15%] Building C object lib/cmetrics/src/CMakeFiles/cmetrics-static.dir/cmt_gauge.c.o
     [ 15%] Building C object lib/cmetrics/src/CMakeFiles/cmetrics-static.dir/cmt_counter.c.o
     [ 16%] Building C object lib/cmetrics/src/CMakeFiles/cmetrics-static.dir/cmt_untyped.c.o
     [ 16%] Building C object lib/cmetrics/src/CMakeFiles/cmetrics-static.dir/cmt_metric.c.o
     [ 16%] Building C object lib/cmetrics/src/CMakeFiles/cmetrics-static.dir/cmt_map.c.o
     [ 16%] Building C object lib/cmetrics/src/CMakeFiles/cmetrics-static.dir/cmt_log.c.o
     [ 16%] Building C object lib/cmetrics/src/CMakeFiles/cmetrics-static.dir/cmt_opts.c.o
     [ 16%] Building C object lib/cmetrics/src/CMakeFiles/cmetrics-static.dir/cmt_time.c.o
     /tmp/nix-build-fluent-bit-1.8.9.drv-0/source/lib/cmetrics/src/cmt_time.c: In function 'cmt_time_now':
     /tmp/nix-build-fluent-bit-1.8.9.drv-0/source/lib/cmetrics/src/cmt_time.c:40:5: error: unknown type name 'clock_serv_t'
        40 |     clock_serv_t cclock;
           |     ^~~~~~~~~~~~
     /tmp/nix-build-fluent-bit-1.8.9.drv-0/source/lib/cmetrics/src/cmt_time.c:41:5: error: unknown type name 'mach_timespec_t'
        41 |     mach_timespec_t mts;
           |     ^~~~~~~~~~~~~~~
     /tmp/nix-build-fluent-bit-1.8.9.drv-0/source/lib/cmetrics/src/cmt_time.c:42:5: warning: implicit declaration of function 'host_get_clock_service' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
        42 |     host_get_clock_service(mach_host_self(), CALENDAR_CLOCK, &cclock);
           |     ^~~~~~~~~~~~~~~~~~~~~~
     /tmp/nix-build-fluent-bit-1.8.9.drv-0/source/lib/cmetrics/src/cmt_time.c:42:28: warning: implicit declaration of function 'mach_host_self' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
        42 |     host_get_clock_service(mach_host_self(), CALENDAR_CLOCK, &cclock);
           |                            ^~~~~~~~~~~~~~
     /tmp/nix-build-fluent-bit-1.8.9.drv-0/source/lib/cmetrics/src/cmt_time.c:42:46: error: 'CALENDAR_CLOCK' undeclared (first use in this function)
        42 |     host_get_clock_service(mach_host_self(), CALENDAR_CLOCK, &cclock);
           |                                              ^~~~~~~~~~~~~~
     /tmp/nix-build-fluent-bit-1.8.9.drv-0/source/lib/cmetrics/src/cmt_time.c:42:46: note: each undeclared identifier is reported only once for each function it appears in
     /tmp/nix-build-fluent-bit-1.8.9.drv-0/source/lib/cmetrics/src/cmt_time.c:43:5: warning: implicit declaration of function 'clock_get_time'; did you mean 'clock_gettime'? [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
        43 |     clock_get_time(cclock, &mts);
           |     ^~~~~~~~~~~~~~
           |     clock_gettime
     /tmp/nix-build-fluent-bit-1.8.9.drv-0/source/lib/cmetrics/src/cmt_time.c:44:7: error: invalid type argument of '->' (have 'struct timespec')
        44 |     tm->tv_sec = mts.tv_sec;
           |       ^~
     /tmp/nix-build-fluent-bit-1.8.9.drv-0/source/lib/cmetrics/src/cmt_time.c:44:21: error: request for member 'tv_sec' in something not a structure or union
        44 |     tm->tv_sec = mts.tv_sec;
           |                     ^
     /tmp/nix-build-fluent-bit-1.8.9.drv-0/source/lib/cmetrics/src/cmt_time.c:45:7: error: invalid type argument of '->' (have 'struct timespec')
        45 |     tm->tv_nsec = mts.tv_nsec;
           |       ^~
     /tmp/nix-build-fluent-bit-1.8.9.drv-0/source/lib/cmetrics/src/cmt_time.c:45:22: error: request for member 'tv_nsec' in something not a structure or union
        45 |     tm->tv_nsec = mts.tv_nsec;
           |                      ^
     /tmp/nix-build-fluent-bit-1.8.9.drv-0/source/lib/cmetrics/src/cmt_time.c:46:5: warning: implicit declaration of function 'mach_port_deallocate' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
        46 |     mach_port_deallocate(mach_task_self(), cclock);
           |     ^~~~~~~~~~~~~~~~~~~~
     /tmp/nix-build-fluent-bit-1.8.9.drv-0/source/lib/cmetrics/src/cmt_time.c:46:26: warning: implicit declaration of function 'mach_task_self' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
        46 |     mach_port_deallocate(mach_task_self(), cclock);
           |                          ^~~~~~~~~~~~~~
     make[2]: *** [lib/cmetrics/src/CMakeFiles/cmetrics-static.dir/build.make:174: lib/cmetrics/src/CMakeFiles/cmetrics-static.dir/cmt_time.c.o] Error 1
     make[1]: *** [CMakeFiles/Makefile2:2741: lib/cmetrics/src/CMakeFiles/cmetrics-static.dir/all] Error 2
    ```
- Use default `stdenv` instead of `gccStdenv`. The only requirement for GCC was the bundled luajit having `DEFAULT_CC = gcc` hardcoded, but it has been fixed with the updated `fix-luajit-darwin.patch` by adding `DEFAULT_CC=cc` to the luajit build command.

---------

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [X] x86_64-darwin
  - [ ] aarch64-darwin
- [X] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/146832
base-commit: ce8a529715bc8551f7e1a3cafd821a257ae8bf76
