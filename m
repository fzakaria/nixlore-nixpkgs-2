From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsMusl.glib fails to build
Date: Wed, 23 Nov 2022 12:23:04 +0000
Message-ID: <202513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202513
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build `pkgsMusl.glib` (I used x86_64-linux)

### Build log

(Just the relevant part)

```
FAILED: glib/tests/cxx-98.p/cxx.cpp.o
g++ -Iglib/tests/cxx-98.p -Iglib/tests -I../glib/tests -I. -I.. -Iglib -I../glib -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wnon-virtual-dtor -Wextra -Wpedantic -Wduplicated-branches -Wimplicit-fallthrough -Wmisleading-indentation -Wunused -Wno-unused-parameter -Wno-cast-function-type -Wno-pedantic -Wno-format-zero-length -Wno-variadic-macros -Werror=format=2 -Werror=init-self -Werror=missing-include-dirs -Werror=pointer-arith -Werror=unused-result -pthread '-DG_LOG_DOMAIN="GLib"' -UG_DISABLE_ASSERT -std=c++98 -MD -MQ glib/tests/cxx-98.p/cxx.cpp.o -MF glib/tests/cxx-98.p/cxx.cpp.o.d -o glib/tests/cxx-98.p/cxx.cpp.o -c ../glib/tests/cxx.cpp
../glib/tests/cxx.cpp: In function ‘int main(int, char**)’:
../glib/tests/cxx.cpp:201:15: error: missing sentinel in function call [-Werror=format=]
  201 |   g_test_init (&argc, &argv, NULL);
      |   ~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~
cc1plus: some warnings being treated as errors
[196/1304] Compiling C object glib/libglib-2.0.so.0.7400.1.p/gvariant.c.o
[197/1304] Compiling C++ object glib/tests/cxx.p/cxx.cpp.o
[198/1304] Compiling C++ object glib/tests/cxx-03.p/cxx.cpp.o
FAILED: glib/tests/cxx-03.p/cxx.cpp.o
g++ -Iglib/tests/cxx-03.p -Iglib/tests -I../glib/tests -I. -I.. -Iglib -I../glib -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wnon-virtual-dtor -Wextra -Wpedantic -Wduplicated-branches -Wimplicit-fallthrough -Wmisleading-indentation -Wunused -Wno-unused-parameter -Wno-cast-function-type -Wno-pedantic -Wno-format-zero-length -Wno-variadic-macros -Werror=format=2 -Werror=init-self -Werror=missing-include-dirs -Werror=pointer-arith -Werror=unused-result -pthread '-DG_LOG_DOMAIN="GLib"' -UG_DISABLE_ASSERT -std=c++03 -MD -MQ glib/tests/cxx-03.p/cxx.cpp.o -MF glib/tests/cxx-03.p/cxx.cpp.o.d -o glib/tests/cxx-03.p/cxx.cpp.o -c ../glib/tests/cxx.cpp
../glib/tests/cxx.cpp: In function ‘int main(int, char**)’:
../glib/tests/cxx.cpp:201:15: error: missing sentinel in function call [-Werror=format=]
  201 |   g_test_init (&argc, &argv, NULL);
      |   ~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~
cc1plus: some warnings being treated as errors

```

We should check in the upstream glib repo whether this has already been reported and fixed, and if not, submit our own fix upstream and then apply it in Nixpkgs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/202513
