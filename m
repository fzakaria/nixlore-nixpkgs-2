From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: JVM default library path includes system folders
Date: Wed, 11 Nov 2020 20:24:52 +0000
Message-ID: <103493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103493
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I encountered this bug when trying to use [JNR](https://github.com/jnr) that does FFI.
The particular call in general was the equivalent _dlopen_ on the libc library and resolving to the system one which would cause a _SIGSEGV_.

Digging into the source some more, you discover that Java sets a **default** value for **java.library.path** if it's not explicitly set.
```c
#ifndef OVERRIDE_LIBPATH
  #if defined(AMD64) || (defined(_LP64) && defined(SPARC)) || defined(PPC64) || defined(S390)
    #define DEFAULT_LIBPATH "/usr/lib64:/lib64:/lib:/usr/lib"
  #else
    #define DEFAULT_LIBPATH "/lib:/usr/lib"
  #endif
#else
  #define DEFAULT_LIBPATH OVERRIDE_LIBPATH
#endif
```
https://github.com/openjdk/jdk/blob/50357d136a775872999055bef61057b884d80693/src/hotspot/os/linux/os_linux.cpp#L413

Adding system libraries (**i.e. /usr/lib**) breaks/invalidates the hermetic invariant needed by Nix.
These library paths are also searched **first** before those set in the _DT_RUNPATH_ of the ELF header as documented.

I suggest the OVERRIDE_LIBPATH is either set to empty string maybe or even the contents of the ELF RUNPATH header itself.

**To Reproduce**
I was using JRuby which makes it easy to reproduce by using a gem which ultimately calls the JNR FFI.
(The following reproduction results in the SIGSEGGV)

```bash
gem install macaddr
jruby -e "require 'macaddr'; require 'jruby/path_helper'; puts Mac.addr"

#
# A fatal error has been detected by the Java Runtime Environment:
#
#  SIGSEGV (0xb) at pc=0x0000000000000680, pid=3229039, tid=0x00007ff8c5834640
#
# JRE version: OpenJDK Runtime Environment (8.0_265) (build 1.8.0_265-ga)
# Java VM: OpenJDK 64-Bit Server VM (25.265-bga mixed mode linux-amd64 compressed oops)
# Problematic frame:
# C  0x0000000000000680
```

**Expected behavior**
Expected behavior is for the FFI call to work! This can be resolved by setting **java.library.path** to the correct lib.
```
export JAVA_TOOL_OPTIONS=-Djava.library.path=/nix/store/bdf8iipzya03h2amgfncqpclf6bmy3a1-glibc-2.32/lib
❯ jruby -e "require 'macaddr'; require 'jruby/path_helper'; puts Mac.addr"
Picked up JAVA_TOOL_OPTIONS: -Djava.library.path=/nix/store/bdf8iipzya03h2amgfncqpclf6bmy3a1-glibc-2.32/lib
Picked up JAVA_TOOL_OPTIONS: -Djava.library.path=/nix/store/bdf8iipzya03h2amgfncqpclf6bmy3a1-glibc-2.32/lib
02:42:0a:fe:32:3c
```

NOTE: I could not merely set **LD_LIBRARY_PATH** because that would apply to everything in my _nix-shell_.
Furthermore, wrapping java is somewhat tedious, `JAVA_TOOL_OPTIONS` seemed pragmatic for now.

**Notify maintainers**
@doronbehar @roberth @manveru 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.17-1rodete4-amd64, Debian GNU/Linux, noversion`
 - multi-user?: `no`


 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(fmzakari): `"home-manager, nixpkgs-20.09pre237891.f9eba87bf03"`
 - nixpkgs: `/home/fmzakari/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
All JDK derivations

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103493
