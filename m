From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lispPackages.magicl: init at v0.9.1
Date: Thu, 18 Nov 2021 19:43:42 +0000
Message-ID: <146527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146527
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Help!

This branch attempts to add the Lisp package [MAGICL](https://github.com/quil-lang/magicl) but currently it only compiles and doesn't load.

More specifically, the Nix package for MAGICL builds fine but when it is then loaded into SBCL with REQUIRE then ASDF tries and fails to recompile a Fortran source file. The reason it fails is simply that the package has moved into the read-only Nix store and we can't write to it anymore. The part I don't understand though is, why does ASDF try to compile this file at all, given that the binary output it wants already exists in the store?

If anyone can shed light on this I would be most grateful!

I've spent some time tracing ASDF internals but I'm none the wiser. I don't see any obvious problem in the [magicl.asd](https://github.com/quil-lang/magicl/blob/master/magicl.asd#L130-L187) file definition although I am not an expert.

Here's a transcript showing the load failing to build `libexpokit.so` when it already exists
```
[luke@snowy:~/git/nixpkgs]$ nix-shell --pure -p sbcl lispPackages.magicl --run "common-lisp.sh --eval '(require :magicl)'"
This is SBCL 2.1.9.nixos, an implementation of ANSI Common Lisp.
More information about SBCL is available at <http://www.sbcl.org/>.

SBCL is free software, provided as is, with absolutely no warranty.
It is mostly in the public domain; some portions are provided under
BSD-style licenses.  See the CREDITS and COPYING files in the
distribution for more information.
ASDF could not load magicl because
Subprocess #<UIOP/LAUNCH-PROGRAM::PROCESS-INFO {1003B45EA3}>
 with command ("gfortran" "-fPIC" "-std=legacy" "-c"
               "/nix/store/14h7avnk675ydvjjfy3pppkv6qdbfffx-lisp-magicl-v0.9.1/lib/common-lisp/magicl/expokit/expokit.f"
               "-o"
               "/nix/store/14h7avnk675ydvjjfy3pppkv6qdbfffx-lisp-magicl-v0.9.1/lib/common-lisp/magicl/expokit/expokit.o")
 exited with error code 1.

debugger invoked on a UIOP/RUN-PROGRAM:SUBPROCESS-ERROR in thread
#<THREAD "main thread" RUNNING {1004AC01F3}>:
  Subprocess #<UIOP/LAUNCH-PROGRAM::PROCESS-INFO {1003B45EA3}>
 with command ("gfortran" "-fPIC" "-std=legacy" "-c"
               "/nix/store/14h7avnk675ydvjjfy3pppkv6qdbfffx-lisp-magicl-v0.9.1/lib/common-lisp/magicl/expokit/expokit.f"
               "-o"
               "/nix/store/14h7avnk675ydvjjfy3pppkv6qdbfffx-lisp-magicl-v0.9.1/lib/common-lisp/magicl/expokit/expokit.o")
 exited with error code 1

Type HELP for debugger help, or (SB-EXT:EXIT) to exit from SBCL.

restarts (invokable by number or by possibly-abbreviated name):
  0: [CONTINUE                     ] IGNORE-ERROR-STATUS
  1: [RETRY                        ] Retry
                                     compiling #<F->SO "magicl/ext-expokit" "expokit" "expokit">.
  2: [ACCEPT                       ] Continue, treating
                                     compiling #<F->SO "magicl/ext-expokit" "expokit" "expokit">
                                     as having been successful.
  3:                                 Retry ASDF operation.
  4: [CLEAR-CONFIGURATION-AND-RETRY] Retry ASDF operation after resetting the
                                     configuration.
  5:                                 Retry ASDF operation.
  6:                                 Retry ASDF operation after resetting the
                                     configuration.
  7:                                 Ignore runtime option --eval "(require :magicl)".
  8: [ABORT                        ] Skip rest of --eval and --load options.
  9:                                 Skip to toplevel READ/EVAL/PRINT loop.
 10: [EXIT                         ] Exit SBCL (calling #'EXIT, killing the process).

(UIOP/RUN-PROGRAM::%CHECK-RESULT 1 :COMMAND ("gfortran" "-fPIC" "-std=legacy" "-c" "/nix/store/14h7avnk675ydvjjfy3pppkv6qdbfffx-lisp-magicl-v0.9.1/lib/common-lisp/magicl/expokit/expokit.f" "-o" "/nix/store/14h7avnk675ydvjjfy3pppkv6qdbfffx-lisp-magicl-v0.9.1/lib/common-lisp/magicl/expokit/expokit.o") :PROCESS #<UIOP/LAUNCH-PROGRAM::PROCESS-INFO {1003B45EA3}> :IGNORE-ERROR-STATUS NIL)
   source: (CERROR "IGNORE-ERROR-STATUS" 'SUBPROCESS-ERROR :COMMAND COMMAND
                   :CODE EXIT-CODE :PROCESS PROCESS)
0] 
; 
; compilation unit aborted
;   caught 1 fatal ERROR condition
* 

# See that the output file already exists
[luke@snowy:~/git/nixpkgs]$ ls /nix/store/14h7avnk675ydvjjfy3pppkv6qdbfffx-lisp-magicl-v0.9.1/lib/common-lisp/magicl/expokit
expokit.f  libexpokit.so  LICENSE-expokit.txt

# Manually run the failing command
[luke@snowy:~/git/nixpkgs]$ nix-shell --pure -p sbcl lispPackages.magicl --run "gfortran -fPIC -std=legacy -c /nix/store/14h7avnk675ydvjjfy3pppkv6qdbfffx-lisp-magicl-v0.9.1/lib/common-lisp/magicl/expokit/expokit.f -o /nix/store/14h7avnk675ydvjjfy3pppkv6qdbfffx-lisp-magicl-v0.9.1/lib/common-lisp/magicl/expokit/expokit.o"
[...]
Assembler messages:
Fatal error: can't create /nix/store/14h7avnk675ydvjjfy3pppkv6qdbfffx-lisp-magicl-v0.9.1/lib/common-lisp/magicl/expokit/expokit.o: Read-only file system
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/146527
base-commit: 410bafefdeb12c7cf85e96a597406c7993f5359d
