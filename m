From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposing another implementation of lisp-modules
Date: Tue, 18 Oct 2022 20:09:05 +0000
Message-ID: <155851.c1282943598@nixpkgs.nixlore.dev>
In-Reply-To: <155851@nixpkgs.nixlore.dev>
References: <155851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155851#issuecomment-1282943598
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having problems with `cl-async`, though I can't exactly pin-point the problem because I'm no expert in neither asdf nor nix at this point.

Demo of failing build: https://github.com/hraban/nix-lisppackages-new-demo

Is this how you're supposed to use it? Specifically it's package `cl-async` that causes the problem. Other packages like `alexandria` work fine.

Full build error:
```
$ nix-build --arg pkgs "import /my/local/nixpkgs-master {}"
this derivation will be built:
  /nix/store/q5jjrwvnl6xw51dv9gzh8ppddf9qcdwy-demo-0.0.1.drv
building '/nix/store/q5jjrwvnl6xw51dv9gzh8ppddf9qcdwy-demo-0.0.1.drv'...
unpacking sources
unpacking source archive /nix/store/ij6b6n6xhllyjqlwxxa6awbzshnkjrsy-nix-lisppackages-new-demo
source root is nix-lisppackages-new-demo
patching sources
configuring
no configure script, doing nothing
building
WARNING: System definition file #P"/nix/store/snf7f23hcrzwsinb3d9zy0yknhb54f0v-cl-async-20211020-git/cl-async.asd" contains definition for system "cl-async-base". Please only define "cl-async" and secondary systems with a name starting with "cl-async/" (e.g. "cl-async/test") in that file.
WARNING: System definition file #P"/nix/store/snf7f23hcrzwsinb3d9zy0yknhb54f0v-cl-async-20211020-git/cl-async.asd" contains definition for system "cl-async-util". Please only define "cl-async" and secondary systems with a name starting with "cl-async/" (e.g. "cl-async/test") in that file.
WARNING: redefining DEFTYPE type to be a class: CL-ASYNC:SOCKET-CLOSED
WARNING: redefining DEFTYPE type to be a class: CL-ASYNC:TCP-EOF
WARNING: redefining DEFTYPE type to be a class: CL-ASYNC:TCP-INFO
WARNING: redefining DEFTYPE type to be a class: CL-ASYNC:TCP-ERROR
WARNING: redefining DEFTYPE type to be a class: CL-ASYNC:TCP-RESET
WARNING: redefining DEFTYPE type to be a class: CL-ASYNC:TCP-TIMEOUT
WARNING: redefining DEFTYPE type to be a class: CL-ASYNC:TCP-REFUSED
WARNING: redefining DEFTYPE type to be a class: CL-ASYNC:TCP-ACCEPT-ERROR
; compiling file "/nix/store/ij6b6n6xhllyjqlwxxa6awbzshnkjrsy-nix-lisppackages-new-demo/src/package.lisp" (written 01 JAN 1970 12:00:01 AM):

; wrote /private/tmp/nix-build-demo-0.0.1.drv-0/nix-lisppackages-new-demo/src/package-tmpGHU3ALSV.fasl
; compilation finished in 0:00:00.007
; compiling file "/nix/store/ij6b6n6xhllyjqlwxxa6awbzshnkjrsy-nix-lisppackages-new-demo/src/demo.lisp" (written 01 JAN 1970 12:00:01 AM):

; wrote /private/tmp/nix-build-demo-0.0.1.drv-0/nix-lisppackages-new-demo/src/demo-tmpAAURSO1.fasl
; compilation finished in 0:00:00.001
WARNING: System definition file #P"/nix/store/snf7f23hcrzwsinb3d9zy0yknhb54f0v-cl-async-20211020-git/cl-async.asd" contains definition for system "cl-async-base". Please only define "cl-async" and secondary systems with a name starting with "cl-async/" (e.g. "cl-async/test") in that file.
WARNING: System definition file #P"/nix/store/snf7f23hcrzwsinb3d9zy0yknhb54f0v-cl-async-20211020-git/cl-async.asd" contains definition for system "cl-async-util". Please only define "cl-async" and secondary systems with a name starting with "cl-async/" (e.g. "cl-async/test") in that file.
WARNING: redefining DEFTYPE type to be a class: CL-ASYNC:SOCKET-CLOSED
WARNING: redefining DEFTYPE type to be a class: CL-ASYNC:TCP-EOF
WARNING: redefining DEFTYPE type to be a class: CL-ASYNC:TCP-INFO
WARNING: redefining DEFTYPE type to be a class: CL-ASYNC:TCP-ERROR
WARNING: redefining DEFTYPE type to be a class: CL-ASYNC:TCP-RESET
WARNING: redefining DEFTYPE type to be a class: CL-ASYNC:TCP-TIMEOUT
WARNING: redefining DEFTYPE type to be a class: CL-ASYNC:TCP-REFUSED
WARNING: redefining DEFTYPE type to be a class: CL-ASYNC:TCP-ACCEPT-ERROR
WARNING: System definition file #P"/nix/store/h20fjqggj7mlzjd9rnbq3rvnszqfd8a8-cl-async-base-20211020-git/cl-async-base.asd" contains definition for system "cl-async-util". Please only define "cl-async-base" and secondary systems with a name starting with "cl-async-base/" (e.g. "cl-async-base/test") in that file.
WARNING: System definition file #P"/nix/store/h20fjqggj7mlzjd9rnbq3rvnszqfd8a8-cl-async-base-20211020-git/cl-async-base.asd" contains definition for system "cl-async". Please only define "cl-async-base" and secondary systems with a name starting with "cl-async-base/" (e.g. "cl-async-base/test") in that file.
Unhandled SB-INT:SIMPLE-FILE-ERROR in thread #<SB-THREAD:THREAD "main thread" RUNNING
                                                {10010800A3}>:
  Error opening #P"/nix/store/h20fjqggj7mlzjd9rnbq3rvnszqfd8a8-cl-async-base-20211020-git/src/util/package-tmpGHU3ALSV.fasl":

    Permission denied

Backtrace for: #<SB-THREAD:THREAD "main thread" RUNNING {10010800A3}>
0: (SB-DEBUG::DEBUGGER-DISABLED-HOOK #<SB-INT:SIMPLE-FILE-ERROR "Error opening ~S" {1001D10CE3}> #<unused argument> :QUIT T)
1: (SB-DEBUG::RUN-HOOK *INVOKE-DEBUGGER-HOOK* #<SB-INT:SIMPLE-FILE-ERROR "Error opening ~S" {1001D10CE3}>)
2: (INVOKE-DEBUGGER #<SB-INT:SIMPLE-FILE-ERROR "Error opening ~S" {1001D10CE3}>)
3: (ERROR SB-INT:SIMPLE-FILE-ERROR :PATHNAME #P"/nix/store/h20fjqggj7mlzjd9rnbq3rvnszqfd8a8-cl-async-base-20211020-git/src/util/package-tmpGHU3ALSV.fasl" :MESSAGE "Permission denied" :FORMAT-CONTROL "Error opening ~S" :FORMAT-ARGUMENTS (#P"/nix/store/h20fjqggj7mlzjd9rnbq3rvnszqfd8a8-cl-async-base-20211020-git/src/util/package-tmpGHU3ALSV.fasl"))
4: (SB-IMPL::FILE-PERROR #P"/nix/store/h20fjqggj7mlzjd9rnbq3rvnszqfd8a8-cl-async-base-20211020-git/src/util/package-tmpGHU3ALSV.fasl" 13 "Error opening ~S" #P"/nix/store/h20fjqggj7mlzjd9rnbq3rvnszqfd8a8-cl-async-base-20211020-git/src/util/package-tmpGHU3ALSV.fasl")
5: (SB-IMPL::%OPEN-ERROR #P"/nix/store/h20fjqggj7mlzjd9rnbq3rvnszqfd8a8-cl-async-base-20211020-git/src/util/package-tmpGHU3ALSV.fasl" 13 NIL :CREATE)
6: (OPEN #P"/nix/store/h20fjqggj7mlzjd9rnbq3rvnszqfd8a8-cl-async-base-20211020-git/src/util/package-tmpGHU3ALSV.fasl" :DIRECTION :IO :ELEMENT-TYPE :DEFAULT :IF-EXISTS NIL :IF-DOES-NOT-EXIST :CREATE :EXTERNAL-FORMAT :UTF-8 :CLASS SB-SYS:FD-STREAM)
7: (UIOP/STREAM:CALL-WITH-TEMPORARY-FILE #<FUNCTION (FLET "BEFORE234" :IN UIOP/STREAM::GET-TEMPORARY-FILE) {534FA74B}> :WANT-STREAM-P NIL :WANT-PATHNAME-P T :DIRECTION :IO :KEEP T :AFTER NIL :DIRECTORY #P"/nix/store/h20fjqggj7mlzjd9rnbq3rvnszqfd8a8-cl-async-base-20211020-git/src/util/" :TYPE "fasl" :PREFIX "package-tmp" :SUFFIX NIL :ELEMENT-TYPE NIL :EXTERNAL-FORMAT NIL)
8: (UIOP/LISP-BUILD:COMPILE-FILE* #P"/nix/store/h20fjqggj7mlzjd9rnbq3rvnszqfd8a8-cl-async-base-20211020-git/src/util/package.lisp" :OUTPUT-FILE #P"/nix/store/h20fjqggj7mlzjd9rnbq3rvnszqfd8a8-cl-async-base-20211020-git/src/util/package.fasl" :EXTERNAL-FORMAT :UTF-8 :WARNINGS-FILE NIL)
9: (ASDF/LISP-ACTION:PERFORM-LISP-COMPILATION #<ASDF/LISP-ACTION:COMPILE-OP > #<ASDF/LISP-ACTION:CL-SOURCE-FILE "cl-async-util" "src/util/package">)
10: ((SB-PCL::EMF ASDF/ACTION:PERFORM) #<unused argument> #<unused argument> #<ASDF/LISP-ACTION:COMPILE-OP > #<ASDF/LISP-ACTION:CL-SOURCE-FILE "cl-async-util" "src/util/package">)
11: ((LAMBDA NIL :IN ASDF/ACTION:CALL-WHILE-VISITING-ACTION))
12: ((:METHOD ASDF/ACTION:PERFORM-WITH-RESTARTS :AROUND (T T)) #<ASDF/LISP-ACTION:COMPILE-OP > #<ASDF/LISP-ACTION:CL-SOURCE-FILE "cl-async-util" "src/util/package">) [fast-method]
13: ((:METHOD ASDF/PLAN:PERFORM-PLAN (T)) #<ASDF/PLAN:SEQUENTIAL-PLAN {1004F6E873}>) [fast-method]
14: ((FLET SB-C::WITH-IT :IN SB-C::%WITH-COMPILATION-UNIT))
15: ((:METHOD ASDF/PLAN:PERFORM-PLAN :AROUND (T)) #<ASDF/PLAN:SEQUENTIAL-PLAN {1004F6E873}>) [fast-method]
16: ((:METHOD ASDF/OPERATE:OPERATE (ASDF/OPERATION:OPERATION ASDF/COMPONENT:COMPONENT)) #<ASDF/OPERATE:BUILD-OP > #<ASDF/SYSTEM:SYSTEM "demo"> :PLAN-CLASS NIL :PLAN-OPTIONS NIL) [fast-method]
17: ((SB-PCL::EMF ASDF/OPERATE:OPERATE) #<unused argument> #<unused argument> #<ASDF/OPERATE:BUILD-OP > #<ASDF/SYSTEM:SYSTEM "demo">)
18: ((LAMBDA NIL :IN ASDF/OPERATE:OPERATE))
19: ((:METHOD ASDF/OPERATE:OPERATE :AROUND (T T)) #<ASDF/OPERATE:BUILD-OP > #<ASDF/SYSTEM:SYSTEM "demo">) [fast-method]
20: ((SB-PCL::EMF ASDF/OPERATE:OPERATE) #<unused argument> #<unused argument> ASDF/OPERATE:BUILD-OP "demo")
21: ((LAMBDA NIL :IN ASDF/OPERATE:OPERATE))
22: ((:METHOD ASDF/OPERATE:OPERATE :AROUND (T T)) ASDF/OPERATE:BUILD-OP "demo") [fast-method]
23: (ASDF/SESSION:CALL-WITH-ASDF-SESSION #<FUNCTION (LAMBDA NIL :IN ASDF/OPERATE:OPERATE) {1004F6528B}> :OVERRIDE T :KEY NIL :OVERRIDE-CACHE T :OVERRIDE-FORCING NIL)
24: ((LAMBDA NIL :IN ASDF/OPERATE:OPERATE))
25: (ASDF/SESSION:CALL-WITH-ASDF-SESSION #<FUNCTION (LAMBDA NIL :IN ASDF/OPERATE:OPERATE) {1004EE5AEB}> :OVERRIDE NIL :KEY NIL :OVERRIDE-CACHE NIL :OVERRIDE-FORCING NIL)
26: ((:METHOD ASDF/OPERATE:OPERATE :AROUND (T T)) ASDF/OPERATE:BUILD-OP "demo") [fast-method]
27: (ASDF/OPERATE:MAKE "demo")
28: (SB-INT:SIMPLE-EVAL-IN-LEXENV (ASDF/OPERATE:MAKE "demo") #<NULL-LEXENV>)
29: (EVAL-TLF (ASDF/OPERATE:MAKE "demo") 4 NIL)
30: ((LABELS SB-FASL::EVAL-FORM :IN SB-INT:LOAD-AS-SOURCE) (ASDF/OPERATE:MAKE "demo") 4)
31: ((LAMBDA (SB-KERNEL:FORM &KEY :CURRENT-INDEX &ALLOW-OTHER-KEYS) :IN SB-INT:LOAD-AS-SOURCE) (ASDF/OPERATE:MAKE "demo") :CURRENT-INDEX 4)
32: (SB-C::%DO-FORMS-FROM-INFO #<FUNCTION (LAMBDA (SB-KERNEL:FORM &KEY :CURRENT-INDEX &ALLOW-OTHER-KEYS) :IN SB-INT:LOAD-AS-SOURCE) {100105664B}> #<SB-C::SOURCE-INFO {1001056613}> SB-C::INPUT-ERROR-IN-LOAD)
33: (SB-INT:LOAD-AS-SOURCE #<SB-SYS:FD-STREAM for "file /private/tmp/nix-build-demo-0.0.1.drv-0/nix-lisppackages-new-demo/build.lisp" {1001050D03}> :VERBOSE NIL :PRINT NIL :CONTEXT "loading")
34: ((LABELS SB-FASL::LOAD-STREAM-1 :IN LOAD) #<SB-SYS:FD-STREAM for "file /private/tmp/nix-build-demo-0.0.1.drv-0/nix-lisppackages-new-demo/build.lisp" {1001050D03}> NIL)
35: (SB-FASL::CALL-WITH-LOAD-BINDINGS #<FUNCTION (LABELS SB-FASL::LOAD-STREAM-1 :IN LOAD) {618782B}> #<SB-SYS:FD-STREAM for "file /private/tmp/nix-build-demo-0.0.1.drv-0/nix-lisppackages-new-demo/build.lisp" {1001050D03}> NIL #<SB-SYS:FD-STREAM for "file /private/tmp/nix-build-demo-0.0.1.drv-0/nix-lisppackages-new-demo/build.lisp" {1001050D03}>)
36: (LOAD #<SB-SYS:FD-STREAM for "file /private/tmp/nix-build-demo-0.0.1.drv-0/nix-lisppackages-new-demo/build.lisp" {1001050D03}> :VERBOSE NIL :PRINT NIL :IF-DOES-NOT-EXIST :ERROR :EXTERNAL-FORMAT :DEFAULT)
37: ((FLET SB-IMPL::LOAD-SCRIPT :IN SB-IMPL::PROCESS-SCRIPT) #<SB-SYS:FD-STREAM for "file /private/tmp/nix-build-demo-0.0.1.drv-0/nix-lisppackages-new-demo/build.lisp" {1001050D03}>)
38: ((FLET SB-UNIX::BODY :IN SB-IMPL::PROCESS-SCRIPT))
39: ((FLET "WITHOUT-INTERRUPTS-BODY-11" :IN SB-IMPL::PROCESS-SCRIPT))
40: (SB-IMPL::PROCESS-SCRIPT "build.lisp")
41: (SB-IMPL::TOPLEVEL-INIT)
42: ((FLET SB-UNIX::BODY :IN SB-IMPL::START-LISP))
43: ((FLET "WITHOUT-INTERRUPTS-BODY-3" :IN SB-IMPL::START-LISP))
44: (SB-IMPL::%START-LISP)

unhandled condition in --disable-debugger mode, quitting
;
; compilation unit aborted
;   caught 1 fatal ERROR condition
error: builder for '/nix/store/q5jjrwvnl6xw51dv9gzh8ppddf9qcdwy-demo-0.0.1.drv' failed with exit code 1;
       last 10 log lines:
       > 40: (SB-IMPL::PROCESS-SCRIPT "build.lisp")
       > 41: (SB-IMPL::TOPLEVEL-INIT)
       > 42: ((FLET SB-UNIX::BODY :IN SB-IMPL::START-LISP))
       > 43: ((FLET "WITHOUT-INTERRUPTS-BODY-3" :IN SB-IMPL::START-LISP))
       > 44: (SB-IMPL::%START-LISP)
       >
       > unhandled condition in --disable-debugger mode, quitting
       > ;
       > ; compilation unit aborted
       > ;   caught 1 fatal ERROR condition
       For full logs, run 'nix log /nix/store/q5jjrwvnl6xw51dv9gzh8ppddf9qcdwy-demo-0.0.1.drv'.
```
The problem seems to be that cl-async.asd defines cl-async-base _and_ cl-async-util, the latter including the former, but somehow when something (?) in the final build step tries to load cl-async-util, it tries to load it from cl-async-base's dir, where cl-async-util hasn't been compiled, which causes it to try and create the .fasl there, which fails. I don't really know where to go from here, unfortunately.

My system:
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
In my local nixpkgs-master checkout, I have cherry-picked two extra commits to make sbcl work:

- 5c12e0efb6108b91bce711337b0ae78b74b8dc1c
- 9a9b1952fe5d9095f3d13f0ad9e66b448f2ee91f

---

Thought I'd share this here as this case study might be of interest in the larger scheme of things. Happy to move it to a separate issue.
