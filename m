From: "sylvorg" <sylvorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meson: build fails with python 3.12
Date: Sun, 09 Feb 2025 08:27:59 +0000
Message-ID: <253751.c2646124115@nixpkgs.nixlore.dev>
In-Reply-To: <253751@nixpkgs.nixlore.dev>
References: <253751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253751#issuecomment-2646124115
X-GitHub-Login: sylvorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Works for me

Doesn't seem to work for me, unfortunately:
```
[0/1] Regenerating build files.
The Meson build system
Version: 1.6.0
Source dir: /build/source/test cases/common/273 both libraries
Build dir: /build/source/b 2e568769ad
Build type: native build
Project name: test both libraries
Project version: undefined
C compiler for the host machine: gcc (gcc 13.3.0 "gcc (GCC) 13.3.0")
C linker for the host machine: gcc ld.bfd 2.43.1
Host machine cpu family: x86_64
Host machine cpu: x86_64
Build targets in project: 5

test both libraries undefined

  User defined options
    backend               : ninja
    default_both_libraries: shared
    default_library       : both
    libdir                : lib
    prefix                : /usr
    use_dep               : False

Found ninja-1.12.1 at /nix/store/10zc8k79ajzisvcngfljff4q1ck6r4s4-ninja-1.12.1/bin/ninja

ERROR: Clock skew detected. File /build/source/b 2e568769ad/../test cases/common/273 both libraries/meson.build has a time stamp 0.2770s in the future.

A full log can be found at /build/source/b 2e568769ad/meson-logs/meson-log.txt
FAILED: build.ninja
/nix/store/3alx4nrhy7ss32i6fmfgj0hp96pfjvx6-python3-3.11.11/bin/python /build/source/meson.py --internal regenerate '/build/source/test cases/common/273 both libraries' .


ninja explain: output build.ninja older than most recent input ../test cases/common/273 both libraries/meson.build (1739061568421619314 vs 1739061569071619326)
Traceback (most recent call last):
  File "/build/source/meson.py", line 27, in <module>
    sys.exit(mesonmain.main())
             ^^^^^^^^^^^^^^^^
  File "/build/source/mesonbuild/mesonmain.py", line 293, in main
    return run(sys.argv[1:], launcher)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/mesonbuild/mesonmain.py", line 279, in run
    return errorhandler(e, 'setup')
           ^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/mesonbuild/mesonmain.py", line 34, in errorhandler
    raise e
  File "/build/source/mesonbuild/mesonmain.py", line 277, in run
    return msetup.run(['--reconfigure'] + args[2:])
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/mesonbuild/msetup.py", line 365, in run
    app.generate()
  File "/build/source/mesonbuild/msetup.py", line 188, in generate
    return self._generate(env, capture, vslite_ctx)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/mesonbuild/msetup.py", line 253, in _generate
    captured_compile_args = intr.backend.generate(capture, vslite_ctx)
                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/mesonbuild/backend/ninjabackend.py", line 682, in generate
    self.generate_ending()
  File "/build/source/mesonbuild/backend/ninjabackend.py", line 3752, in generate_ending
    deps = self.get_regen_filelist()
           ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/mesonbuild/backend/backends.py", line 1371, in get_regen_filelist
    self.check_clock_skew(deps)
  File "/build/source/mesonbuild/backend/backends.py", line 1398, in check_clock_skew
    raise MesonException(f'Clock skew detected. File {absf} has a time stamp {delta:.4f}s in the future.')
mesonbuild.utils.core.MesonException: Clock skew detected. File /build/source/b 2e568769ad/../test cases/common/273 both libraries/meson.build has a time stamp 0.2770s in the future.
ninja: error: rebuilding 'build.ninja': subcommand failed



Total passed tests:  477
Total failed tests:  1
Total skipped tests: 102

All failures:
  -> common: 273 both libraries    (default_library=both default_both_libraries=shared use_dep=False)
  CC       libshadow_la-getdate.lo
In file included from sizeof.h:15,
                 from utmp.c:26:
must_be.h:53:17: warning: anonymous struct declared inside parameter list will not be visible outside of this definition or declaration
   53 |                 struct {                                                      \
      |                 ^~~~~~
must_be.h:96:31: note: in expansion of macro 'must_be'
   96 | #define must_be_array(a)      must_be(is_array(a))
      |                               ^~~~~~~
sizeof.h:20:43: note: in expansion of macro 'must_be_array'
   20 | #define SIZEOF_ARRAY(a)      (sizeof(a) + must_be_array(a))
      |                                           ^~~~~~~~~~~~~
sizeof.h:21:31: note: in expansion of macro 'SIZEOF_ARRAY'
   21 | #define NITEMS(a)            (SIZEOF_ARRAY((a)) / sizeof((a)[0]))
      |                               ^~~~~~~~~~~~
utmp.c:34:23: note: in expansion of macro 'NITEMS'
   34 | #define UTX_LINESIZE  NITEMS(memberof(struct utmpx, ut_line))
      |                       ^~~~~~
utmp.c:41:26: note: in expansion of macro 'UTX_LINESIZE'
   41 | is_my_tty(const char tty[UTX_LINESIZE])
      |                          ^~~~~~~~~~~~
```
