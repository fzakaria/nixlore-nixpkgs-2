From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python's ctypes broken on macOS Big Sur
Date: Mon, 19 Jul 2021 10:34:38 +0000
Message-ID: <105038.c882439382@nixpkgs.nixlore.dev>
In-Reply-To: <105038@nixpkgs.nixlore.dev>
References: <105038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105038#issuecomment-882439382
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A more polymorphic/cross-compatible alternative to using `_dyld_shared_cache_contains_path` from `mach-o/dyld` is to use `dlopen`, as described in the MacOS Big Sur 11.0.1 release notes:
```c
// library_exists.c
#include <stdio.h>
#include <dlfcn.h>

int library_exists(const char* path) {
    void* handle = dlopen(path, RTLD_LAZY);
    if (handle != NULL) {
        dlclose(handle);
        return 1;
    }
    return 0;
}

int main(int argc, char** argv) {
    const char* path = argv[1];
    if (library_exists(path)) {
        printf("Library (%s) exists\n", path);
    } else {
        printf("Library (%s) not found\n", path);
    }
    return 0;
}
```
As we can see below, this can be compiled on either Big Sur or Catalina - and does not require any define-flags when compiling

### Catalina
```sh
tobias@Catalina ctest % clang library_exists.c -o library_exists
tobias@Catalina ctest % ./library_exists /usr/lib/libc.dylib
Library (/usr/lib/libc.dylib) exists
tobias@Catalina ctest % ./library_exists /usr/lib/libc1.dylib
Library (/usr/lib/libc1.dylib) not found
```
### Big Sur
```sh
tobias@BigSur ctest % clang library_exists.c -o library_exists
tobias@BigSur ctest % ./library_exists /usr/lib/libc.dylib
Library (/usr/lib/libc.dylib) exists
tobias@BigSur ctest % ./library_exists /usr/lib/libc1.dylib
Library (/usr/lib/libc1.dylib) not found
```
### ctypes change
Imagine that we have wrapped this function into a CPython function importable from `_ctypes`:
```py
# lib/python3.9/ctypes/macholib/dyld.py
# ...

from _ctypes import library_exists

# ...

def dyld_find(name, executable_path=None, env=None):
    """
    Find a library or framework using dyld semantics
    """
    for path in dyld_image_suffix_search(chain(
                dyld_override_search(name, env),
                dyld_executable_path_search(name, executable_path),
                dyld_default_search(name, env),
            ), env):

        if library_exists(path):
            return path

# ...

```
