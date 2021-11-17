From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oil: compile from source
Date: Wed, 17 Nov 2021 22:45:41 +0000
Message-ID: <146419.c972189826@nixpkgs.nixlore.dev>
In-Reply-To: <146419@nixpkgs.nixlore.dev>
References: <146419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146419#issuecomment-972189826
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The linux error is due to a make target being in the parent directory while I'm just trying to build the child directory including python 2.7.
Trying to build completely from source, I get the following error
```
/nix/store/i9nqsplgfxfx5c1aa2v1hml7lla1r3s8-glibc-2.33-56-dev/include/features.h:281: note: this is the lo
  281 | # define _POSIX_C_SOURCE 200809L
      |
.....
----------------------------------------------------------------------
Ran 5 tests in 0.000s

OK
-rwxr-xr-x 1 nixbld1 nixbld 55328 Nov 17 23:00 _devbuild/bin/time-helper
Removing _devbuild/help/*
_tmp/doc/oil-help-topics -> (doctools/cmark) -> _release/VERSION/doc/oil-help-topics.html
_tmp/doc/oil-help -> (doctools/cmark) -> _release/VERSION/doc/oil-help.html
_tmp/doc/osh-help-topics -> (doctools/cmark) -> _release/VERSION/doc/osh-help-topics.html
_tmp/doc/osh-help -> (doctools/cmark) -> _release/VERSION/doc/osh-help.html
  (doctools/make_help) -> 10 groups
  (doctools/make_help) -> 9 groups
_release/VERSION/doc/osh-help.html _release/VERSION/doc/oil-help.html -> (doctools/make_help) -> 208 cards
building
./configure
./configure: Wrote _build/detected-config.sh and _build/detected-config.h
test -d _build/opy && \
  build/actions.sh app-deps opy /tmp/nix-build-oil-0.9.3.drv-0/source:/tmp/nix-build-oil-0.9.3.drv-0/sourc
         Before importing: 16 modules
         Importing 'bin.opy_'
         After importing: 221 modules
build/actions.sh make-dotd opy _build/opy/app-deps-c.txt > _build/opy/ovm.d
test -d _build/oil && \
  build/actions.sh app-deps oil /tmp/nix-build-oil-0.9.3.drv-0/source:/tmp/nix-build-oil-0.9.3.drv-0/sourc
         Before importing: 16 modules
         Importing 'bin.oil'
         Error importing 'bin.oil' with sys.path ['/tmp/nix-build-oil-0.9.3.drv-0/source/build', '/tmp/nix
Traceback (most recent call last):
  File "build/app_deps.py", line 149, in <module>
    sys.exit(main(sys.argv))
  File "build/app_deps.py", line 116, in main
    for mod_type, x, y in FilterModules(modules):
  File "build/app_deps.py", line 74, in FilterModules
    for module, full_path in modules:
  File "build/app_deps.py", line 33, in ImportMain
    __import__(main_module)
  File "/tmp/nix-build-oil-0.9.3.drv-0/source/bin/oil.py", line 38, in <module>
    from core import shell
  File "/tmp/nix-build-oil-0.9.3.drv-0/source/core/shell.py", line 43, in <module>
    from oil_lang import builtin_oil
  File "/tmp/nix-build-oil-0.9.3.drv-0/source/oil_lang/builtin_oil.py", line 29, in <module>
    import yajl
ImportError: No module named yajl
make: *** Deleting file '_build/oil/app-deps-c.txt'
test -d _build/hello && \
  build/actions.sh app-deps hello /tmp/nix-build-oil-0.9.3.drv-0/source/build/testdata:/tmp/nix-build-oil-
         Before importing: 16 modules
         Importing 'hello'
Hello from hello.py
sys.path: ['/tmp/nix-build-oil-0.9.3.drv-0/source/build', '/tmp/nix-build-oil-0.9.3.drv-0/source/build/tes
sys.argv: ['build/app_deps.py', 'both', 'hello', '_build/hello/app-deps']
hello _OVM_IS_BUNDLE None
Hello from lib.py
         After importing: 34 modules
build/actions.sh make-dotd hello _build/hello/app-deps-c.txt > _build/hello/ovm.d
test -d _build/oil && \
  build/actions.sh app-deps oil /tmp/nix-build-oil-0.9.3.drv-0/source:/tmp/nix-build-oil-0.9.3.drv-0/sourc
         Before importing: 16 modules
         Importing 'bin.oil'
         Error importing 'bin.oil' with sys.path ['/tmp/nix-build-oil-0.9.3.drv-0/source/build', '/tmp/nix
Traceback (most recent call last):
  File "build/app_deps.py", line 149, in <module>
    sys.exit(main(sys.argv))
  File "build/app_deps.py", line 116, in main
    for mod_type, x, y in FilterModules(modules):
  File "build/app_deps.py", line 74, in FilterModules
    for module, full_path in modules:
  File "build/app_deps.py", line 33, in ImportMain
    __import__(main_module)
  File "/tmp/nix-build-oil-0.9.3.drv-0/source/bin/oil.py", line 38, in <module>
    from core import shell
  File "/tmp/nix-build-oil-0.9.3.drv-0/source/core/shell.py", line 43, in <module>
    from oil_lang import builtin_oil
  File "/tmp/nix-build-oil-0.9.3.drv-0/source/oil_lang/builtin_oil.py", line 29, in <module>
    import yajl
ImportError: No module named yajl
make: *** Deleting file '_build/oil/app-deps-c.txt'
make: *** No rule to make target '_build/oil/app-deps-c.txt', needed by '_build/oil/all-deps-c.txt'.  Stop
.
```
Perhaps it's just a missing step to copy yajl into the dependencies directory. Or a missing symlink.

@andychu One problem I ran into is that there is a naked python2 call in the shell scripts. Perhaps it's best to use the compiled python 2.7.13 from the repo. Just a thought.
