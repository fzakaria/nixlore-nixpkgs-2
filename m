From: "Ashvith10" <Ashvith10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Improve section on how to use Quicklisp/ASDF/other library manager for `lisp-modules`
Date: Tue, 22 Aug 2023 00:54:32 +0000
Message-ID: <248132.c1687253982@nixpkgs.nixlore.dev>
In-Reply-To: <248132@nixpkgs.nixlore.dev>
References: <248132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248132#issuecomment-1687253982
X-GitHub-Login: Ashvith10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Uthar thanks for answer. However, looks like I'm in the wrong here - I should have updated my progress and the misinformation in the top post. `lem-ncurses` and `lem-sdl2` are the packages we're trying to make. The first one is the text editor for terminal, and the second one offers an interface using SDL. The issue right now is when I try to run the build script, it fails because QL does not exist:
```console
NIXPKGS_ALLOW_UNFREE=1 nix-build ~/Desktop/nixpkgs/ -A lem
this derivation will be built:
  /nix/store/4953l3j2q6xny16aa2ciwcgdhwllyqlb-lem-2.1.0.drv
building '/nix/store/4953l3j2q6xny16aa2ciwcgdhwllyqlb-lem-2.1.0.drv'...
unpacking sources
unpacking source archive /nix/store/1l32gh6cdg0817gnhdzyjv81hinglicy-lem
source root is lem
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
building
This is SBCL 2.3.7.nixos, an implementation of ANSI Common Lisp.
More information about SBCL is available at <http://www.sbcl.org/>.

SBCL is free software, provided as is, with absolutely no warranty.
It is mostly in the public domain; some portions are provided under
BSD-style licenses.  See the CREDITS and COPYING files in the
distribution for more information.
While evaluating the form starting at line 1, column 0
  of #P"/build/lem/scripts/patch-build-ncurses.lisp":

debugger invoked on a SB-C::INPUT-ERROR-IN-LOAD in thread
#<THREAD tid=35 "main thread" RUNNING {1001098003}>:
  READ error during LOAD:

    Package QL does not exist.

      Line: 1, Column: 13, File-Position: 12

      Stream: #<SB-INT:FORM-TRACKING-STREAM for "file /build/lem/scripts/patch.lisp" {10010EB113}>

Type HELP for debugger help, or (SB-EXT:EXIT) to exit from SBCL.

restarts (invokable by number or by possibly-abbreviated name):
  0: [ABORT   ] Abort loading file "/build/lem/scripts/patch.lisp".
  1: [RETRY   ] Retry EVAL of current toplevel form.
  2: [CONTINUE] Ignore error and continue loading file "/build/lem/scripts/patch-build-ncurses.lisp".
  3:            Abort loading file "/build/lem/scripts/patch-build-ncurses.lisp".
  4:            Ignore runtime option --load "scripts/patch-build-ncurses.lisp".
  5:            Skip rest of --eval and --load options.
  6:            Skip to toplevel READ/EVAL/PRINT loop.
  7: [EXIT    ] Exit SBCL (calling #'EXIT, killing the process).

(SB-C:COMPILER-ERROR SB-C::INPUT-ERROR-IN-LOAD :CONDITION #<SB-INT:SIMPLE-READER-PACKAGE-ERROR "Package ~A does not exist." {10010EC0A3}> :STREAM #<SB-INT:FORM-TRACKING-STREAM for "file /build/lem/scripts/patch.lisp" {10010EB113}>)
0] 

debugger invoked on a SB-C::INPUT-ERROR-IN-LOAD in thread
#<THREAD tid=35 "main thread" RUNNING {1001098003}>:
  READ error during LOAD:

    Package QL does not exist.

      Line: 3, Column: 13, File-Position: 41

      Stream: #<SB-INT:FORM-TRACKING-STREAM for "file /build/lem/scripts/patch-build-ncurses.lisp" {10010E9303}>

Type HELP for debugger help, or (SB-EXT:EXIT) to exit from SBCL.

restarts (invokable by number or by possibly-abbreviated name):
  0: [ABORT   ] Abort loading file "/build/lem/scripts/patch-build-ncurses.lisp".
  1: [CONTINUE] Ignore runtime option --load "scripts/patch-build-ncurses.lisp".
  2:            Skip rest of --eval and --load options.
  3:            Skip to toplevel READ/EVAL/PRINT loop.
  4: [EXIT    ] Exit SBCL (calling #'EXIT, killing the process).

(SB-C:COMPILER-ERROR SB-C::INPUT-ERROR-IN-LOAD :CONDITION #<SB-INT:SIMPLE-READER-PACKAGE-ERROR "Package ~A does not exist." {10010EF413}> :STREAM #<SB-INT:FORM-TRACKING-STREAM for "file /build/lem/scripts/patch-build-ncurses.lisp" {10010E9303}>)
0] 
* @nix { "action": "setPhase", "phase": "installPhase" }
installing
TODO: Install phase jobs...
post-installation fixup
error: builder for '/nix/store/4953l3j2q6xny16aa2ciwcgdhwllyqlb-lem-2.1.0.drv' failed to produce output path for output 'out' at '/nix/store/4953l3j2q6xny16aa2ciwcgdhwllyqlb-lem-2.1.0.drv.chroot/nix/store/j0w36vr2as8kfq18da52sw78bz6rszy3-lem-2.1.0'
```
As you can see here:

https://github.com/NixOS/nixpkgs/commit/3580e652c4f5f5ef9d0dd55bffdc9a6cb77438b5#diff-747ef7569291a19b3bf100b11871e130bd1b1457e6cbc430f5deff0acc1a8f4cR32-R35
```nix
  sbcl' = pkgs.sbcl.withPackages (ps: with ps; [
    quick-patch
    external-program
    log4cl    // Reason mentioned
    esrap    // below for adding them
    cl-charms
  ]);

  nativeBuildInputs = [ sbcl' ];

  buildPhase = ''
    ${sbcl'}/bin/sbcl \
    --load scripts/patch-build-ncurses.lisp
  '';
```
This is the file we're trying to run to build:

https://github.com/lem-project/lem/blob/df71cf266e5cd0bcb64cb73ccd6201212f67b23c/scripts/patch-build-ncurses.lisp#L1-L7

which is trying to run this file:

https://github.com/lem-project/lem/blob/df71cf266e5cd0bcb64cb73ccd6201212f67b23c/scripts/patch.lisp#L1-L10

Since we didn't need this (because the very packages were updated to the same commit in nixpkgs as mentioned here in the patch), I got rid of it in my personal copy of the project, added them through the Nix packages.

Now, here's where the problem starts:

https://github.com/lem-project/lem/blob/df71cf266e5cd0bcb64cb73ccd6201212f67b23c/scripts/patch-build-ncurses.lisp#L3

and

https://github.com/lem-project/lem/blob/df71cf266e5cd0bcb64cb73ccd6201212f67b23c/scripts/patch-build-sdl2.lisp#L3

Since ql:quickload isn't working, it fails here. These "packages" are in the root of the repo, and I'm not able to figure out how to add them.
