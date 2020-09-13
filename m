From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_hop:_2.5.1_=E2=86=92_3.3.0?=
Date: Sun, 13 Sep 2020 16:26:16 +0000
Message-ID: <97887.c691692986@nixpkgs.nixlore.dev>
In-Reply-To: <97887@nixpkgs.nixlore.dev>
References: <97887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97887#issuecomment-691692986
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build for me on macos 10.14:

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/b98wxml7lx1ysd0cd4r1a5nswka9bg0n-bigloo-4.3h.tar.gz
source root is bigloo-4.3h
setting SOURCE_DATE_EPOCH to timestamp 1589265422 of file bigloo-4.3h/bglpkg/configure.scm
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
configure flags: --prefix=/nix/store/c9r8inq2jn2z8218pp1fq9fqh5gjn0bf-bigloo-4.3h
Checking local configuration...
executing ./autoconf/os -> darwin
executing ./autoconf/cpu -> x86_64
executing ./autoconf/osversion -> 18.7.0
executing ./autoconf/user -> nixbld1
executing ./autoconf/cctest -> clang
executing ./autoconf/alignment -> 3
executing ./autoconf/macosx -> yes
* MacOS X tuning enabled
executing ./autoconf/ascpp -> clang -c -x assembler-with-cpp
executing ./autoconf/arflags -> qc
executing ./autoconf/ranlib -> yes
executing ./autoconf/strip -> true
executing ./autoconf/thread -> -D_THREAD_SAFE -D_REENTRANT -DGC_THREADS -DFINALIZE_ON_DEMAND
executing ./autoconf/pthread -> -lpthread
executing ./autoconf/pthreadlock -> 0
executing ./autoconf/pthreadspinlock -> 0
executing ./autoconf/pthreadmutexrec -> 1
executing ./autoconf/pthreadcondvtimedwait -> 0
executing ./autoconf/pthreadtimedjoin -> 0
executing ./autoconf/pthreadlocalstorage -> 
executing ./autoconf/pthreadkill -> PTHREAD_KILL
executing ./autoconf/nbprocs -> 8
executing ./autoconf/semaphore -> 1
executing ./autoconf/lockf -> 1
executing ./autoconf/gcflags -> -DHAS_X86_THREAD_STATE64___RAX
executing ./autoconf/maemo.arm -> no
+ Installing custom GC (gc-8.0.4) source code.
executing ./autoconf/config.guess -> --host=x86_64-apple-darwin18.7.0 --build=x86_64-apple-darwin18.7.0
+ Configuring custom GC (gc-8.0.4)...
Configuring custom multi-threaded GC...
configure: WARNING: "Explicit GC_INIT() calls may be required."
executing ./autoconf/gcversion -> 804

Preparing and configuring custom gmp (gmp/gmp-6.1.2.tgz)...
executing ./autoconf/configfsf.guess -> --host=haswell-apple-darwin18.7.0 --build=haswell-apple-darwin18.7.0

+ Installing custom libuv (v1.20.3) source code.
+ Configuring custom libuv...
+ glibtoolize --copy
./autogen.sh: line 43: glibtoolize: command not found
executing ./autoconf/config.guess -> 
./configure-libuv: line 21: ./configure: No such file or directory
configure libuv fail, see configure.log file.
```
