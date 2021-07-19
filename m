From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python's ctypes broken on macOS Big Sur
Date: Mon, 19 Jul 2021 02:06:04 +0000
Message-ID: <105038.c882175717@nixpkgs.nixlore.dev>
In-Reply-To: <105038@nixpkgs.nixlore.dev>
References: <105038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105038#issuecomment-882175717
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python's configure-script seems to automatically define `HAVE_DYLD_SHARED_CACHE_CONTAINS_PATH` if it can import `_dyld_shared_cache_contains_path` from `<mach-o/dyld.h>`.
https://github.com/python/cpython/blob/2c2055884420f22afb4d2045bbdab7aa1394cb63/configure.ac#L3790-L3794

This probably means that if the build server used to populate the nixpkgs cache itself was running on Big Sur, then ctypes.util.find_library would automatically work in nixpkgs.python39.

To better understand why this define-flag exists in the first place, consider the following:
```c
// main.c
#include <stdio.h>
#include <mach-o/dyld.h>

void not_used(void) {
  _dyld_shared_cache_contains_path("test");
}

int main(void) {
  printf("Hello world\n");
  return 0;
}
```
Trying to compile this on MacOS Big Sur works fine:
```sh
tobias@BigSur ctest % clang main.c
```
But trying to compile it on MacOS Catalina is a different story:
```sh
tobias@Catalina ctest % clang main.c
main.c:5:3: error: implicit declaration of function '_dyld_shared_cache_contains_path' is invalid in C99 [-Werror,-Wimplicit-function-declaration]
  _dyld_shared_cache_contains_path("test");
  ^
1 error generated.
```
