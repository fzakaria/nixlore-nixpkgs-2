From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cling is packaged in a way that makes it slightly inconvenient to work with an external clang
Date: Wed, 30 Dec 2020 15:09:01 +0000
Message-ID: <107970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107970
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @thomasjm because maintainer.

https://github.com/codedownio/nixpkgs/blob/8c36b50a23bd4cd806e573c248361b3340d89781/pkgs/development/interpreters/cling/default.nix puts clang and cling headers in the same directory, which then gets included as a single `-I` include path on the command line, meaning I have to split it up in order to `#include` clang header files from a different version without breakage. It would be more convenient if the directories were included individually and I only had to rewrite the command without the implicit clang and with my own clang.

Observe specifically `/nix/store/5maaxj22nspy8nm4c19sxjmwy8pyijgq-cling-unwrapped-0.7/include`:
```
$ cat $(which cling)
#! /nix/store/4l7wsi6h6283194r6fqy1731qxlagq62-bash-4.4-p23/bin/bash -e
exec "/nix/store/5maaxj22nspy8nm4c19sxjmwy8pyijgq-cling-unwrapped-0.7/bin/cling"  -isystem  /nix/store/wmzmnnrj780268ybilmcfyd3grn5qzi6-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/../../../../include/c++/9.3.0 -isystem  /nix/store/wmzmnnrj780268ybilmcfyd3grn5qzi6-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/../../../../include/c++/9.3.0/x86_64-unknown-linux-gnu -isystem  /nix/store/wmzmnnrj780268ybilmcfyd3grn5qzi6-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/../../../../include/c++/9.3.0/backward  -nostdinc -nostdinc++ -isystem /nix/store/myska9y3fhkymhkp6rn3zqrgjwyq9wx3-glibc-2.32-10-dev/include -I /nix/store/5maaxj22nspy8nm4c19sxjmwy8pyijgq-cling-unwrapped-0.7/include -I /nix/store/5maaxj22nspy8nm4c19sxjmwy8pyijgq-cling-unwrapped-0.7/lib/clang/5.0.2/include "$@"

$ cling -v
Adding library paths from 'LD_LIBRARY_PATH':
cling version 0.7
clang version 5.0.2 
Target: x86_64-unknown-linux-gnu
Thread model: posix
InstalledDir: /nix/store/5maaxj22nspy8nm4c19sxjmwy8pyijgq-cling-unwrapped-0.7/bin
#include "..." search starts here:
#include <...> search starts here:
 /nix/store/5maaxj22nspy8nm4c19sxjmwy8pyijgq-cling-unwrapped-0.7/include
 /nix/store/5maaxj22nspy8nm4c19sxjmwy8pyijgq-cling-unwrapped-0.7/lib/clang/5.0.2/include
 /nix/store/wmzmnnrj780268ybilmcfyd3grn5qzi6-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/../../../../include/c++/9.3.0
 /nix/store/wmzmnnrj780268ybilmcfyd3grn5qzi6-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/../../../../include/c++/9.3.0/x86_64-unknown-linux-gnu
 /nix/store/wmzmnnrj780268ybilmcfyd3grn5qzi6-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/../../../../include/c++/9.3.0/backward
 /nix/store/myska9y3fhkymhkp6rn3zqrgjwyq9wx3-glibc-2.32-10-dev/include
End of search list.
Setting up system headers with clang:
#include "..." search starts here:
#include <...> search starts here:
 /nix/store/5maaxj22nspy8nm4c19sxjmwy8pyijgq-cling-unwrapped-0.7/include
 /nix/store/5maaxj22nspy8nm4c19sxjmwy8pyijgq-cling-unwrapped-0.7/lib/clang/5.0.2/include
 /nix/store/wmzmnnrj780268ybilmcfyd3grn5qzi6-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/../../../../include/c++/9.3.0
 /nix/store/wmzmnnrj780268ybilmcfyd3grn5qzi6-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/../../../../include/c++/9.3.0/x86_64-unknown-linux-gnu
 /nix/store/wmzmnnrj780268ybilmcfyd3grn5qzi6-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/../../../../include/c++/9.3.0/backward
 /nix/store/myska9y3fhkymhkp6rn3zqrgjwyq9wx3-glibc-2.32-10-dev/include
End of search list.
#include "cling/Interpreter/RuntimeUniverse.h"
namespace cling { class Interpreter; namespace runtime { Interpreter* gCling=(Interpreter*)0x7ffc7f402110;}}
extern "C" int __cxa_atexit(void (*f)(void*), void*, void*)  noexcept;
#define __dso_handle ((void*)0x7ffc7f402110)
extern "C" int atexit(void(*f)())  throw ()  { return __cxa_atexit((void(*)(void*))f, 0, __dso_handle); }
extern "C++" int at_quick_exit(void(*f)())  throw ()  { return __cxa_atexit((void(*)(void*))f, 0, __dso_handle); }
Added include paths:
  .

****************** CLING ******************
* Type C++ code and press enter to run it *
*             Type .q to exit             *
*******************************************
[cling]$ .q

$ ls /nix/store/5maaxj22nspy8nm4c19sxjmwy8pyijgq-cling-unwrapped-0.7/include
clang  clang-c  cling
```
(tangentially related: https://github.com/root-project/cling/issues/374)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107970
