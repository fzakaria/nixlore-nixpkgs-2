From: "PAI5REECHO" <PAI5REECHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Barrier package failing to build
Date: Sun, 24 Apr 2022 15:25:32 +0000
Message-ID: <170103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170103
X-GitHub-Login: PAI5REECHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `barrier` package is failing to build

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `nix build github:nixos/nixpkgs/master#barrier`
```
...
[ 12%] Building CXX object src/lib/base/CMakeFiles/base.dir/Event.cpp.o
In file included from /build/source/src/./lib/base/EventTypes.h:20,
                 from /build/source/src/./lib/io/StreamBuffer.h:21,
                 from /build/source/src/lib/io/StreamBuffer.cpp:19:
/build/source/src/./lib/base/Event.h:63:37: error: 'NULL' was not declared in this scope
   63 |     Event(Type type, void* target = NULL, void* data = NULL,
      |                                     ^~~~
/build/source/src/./lib/base/Event.h:23:1: note: 'NULL' is defined in header '<cstddef>'; did you forget to '#include <cstddef>'?
   22 | #include "common/stdmap.h"
  +++ |+#include <cstddef>
   23 |
/build/source/src/./lib/base/Event.h:63:56: error: 'NULL' was not declared in this scope
   63 |     Event(Type type, void* target = NULL, void* data = NULL,
      |                                                        ^~~~
/build/source/src/./lib/base/Event.h:63:56: note: 'NULL' is defined in header '<cstddef>'; did you forget to '#include <cstddef>'?
[ 12%] Building CXX object src/lib/mt/CMakeFiles/mt.dir/Lock.cpp.o
/build/source/src/lib/io/StreamBuffer.cpp: In member function 'const void* StreamBuffer::peek(UInt32)':
/build/source/src/lib/io/StreamBuffer.cpp:49:16: error: 'NULL' was not declared in this scope
   49 |         return NULL;
      |                ^~~~
/build/source/src/lib/io/StreamBuffer.cpp:26:1: note: 'NULL' is defined in header '<cstddef>'; did you forget to '#include <cstddef>'?
   25 | #include <cassert>
  +++ |+#include <cstddef>
   26 |
make[2]: *** [src/lib/io/CMakeFiles/io.dir/build.make:76: src/lib/io/CMakeFiles/io.dir/StreamBuffer.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:577: src/lib/io/CMakeFiles/io.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 12%] Building CXX object src/lib/mt/CMakeFiles/mt.dir/Mutex.cpp.o
In file included from /build/source/src/lib/base/Event.cpp:19:
/build/source/src/./lib/base/Event.h:63:37: error: 'NULL' was not declared in this scope
   63 |     Event(Type type, void* target = NULL, void* data = NULL,
      |                                     ^~~~
/build/source/src/./lib/base/Event.h:23:1: note: 'NULL' is defined in header '<cstddef>'; did you forget to '#include <cstddef>'?
   22 | #include "common/stdmap.h"
  +++ |+#include <cstddef>
   23 |
/build/source/src/./lib/base/Event.h:63:56: error: 'NULL' was not declared in this scope
   63 |     Event(Type type, void* target = NULL, void* data = NULL,
      |                                                        ^~~~
/build/source/src/./lib/base/Event.h:63:56: note: 'NULL' is defined in header '<cstddef>'; did you forget to '#include <cstddef>'?
[ 13%] Building CXX object src/lib/mt/CMakeFiles/mt.dir/Thread.cpp.o
[ 13%] Building CXX object src/lib/mt/CMakeFiles/mt.dir/XMT.cpp.o
make[2]: *** [src/lib/base/CMakeFiles/base.dir/build.make:76: src/lib/base/CMakeFiles/base.dir/Event.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:499: src/lib/base/CMakeFiles/base.dir/all] Error 2
[ 14%] Linking CXX static library libmt.a
[ 14%] Built target mt
make: *** [Makefile:166: all] Error 2
```
### Expected behavior
The package to build successfully without errors

### Notify maintainers
@phryneas

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.1, NixOS, 22.05 (Quokka), 22.05.20220417.1ffba9f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.0pre20220422_7f814d6`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170103
