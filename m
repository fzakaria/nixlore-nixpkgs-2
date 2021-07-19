From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python's ctypes broken on macOS Big Sur
Date: Mon, 19 Jul 2021 00:55:44 +0000
Message-ID: <105038.c882149215@nixpkgs.nixlore.dev>
In-Reply-To: <105038@nixpkgs.nixlore.dev>
References: <105038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105038#issuecomment-882149215
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Digging into the source code in Python ctypes, we see the following code that is responsible for `None` being returned:
```py
# /nix/store/1z0mfkg7hvdh0yzv0gljxpqplv69b4mk-python3-3.9.4/lib/python3.9/ctypes/macholib/dyld.py

# ...

try:
    from _ctypes import _dyld_shared_cache_contains_path
except ImportError:
    def _dyld_shared_cache_contains_path(*args):
        raise NotImplementedError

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

        if os.path.isfile(path):
            return path
        try:
            if _dyld_shared_cache_contains_path(path):
                return path
        except NotImplementedError:
            pass
# ...
```
Notice that `os.path.isfile` will work on MacOS Catalina, but it won't work on MacOS Big Sur, since the shared libraries are no longer present as files in the file system.

The `_dyld_shared_cache_contains_path`-function here seems to be an attempted solution for MacOS Big Sur. Notice that in case this function fails to import on MacOS Big Sur, dyld_find will simply return None.

Let's verify that this import actually fails:
```sh
tobias@Catalina ~ % nix-shell -p python39 --run "python -c 'from _ctypes import _dyld_shared_cache_contains_path'"
Traceback (most recent call last):
  File "<string>", line 1, in <module>
ImportError: cannot import name '_dyld_shared_cache_contains_path' from '_ctypes' (/nix/store/1z0mfkg7hvdh0yzv0gljxpqplv69b4mk-python3-3.9.4/lib/python3.9/lib-dynload/_ctypes.cpython-39-darwin.so)
```
```sh
tobias@BigSur ~ % nix-shell -p python39 --run "python -c 'from _ctypes import _dyld_shared_cache_contains_path'"
Traceback (most recent call last):
  File "<string>", line 1, in <module>
ImportError: cannot import name '_dyld_shared_cache_contains_path' from '_ctypes' (/nix/store/1z0mfkg7hvdh0yzv0gljxpqplv69b4mk-python3-3.9.4/lib/python3.9/lib-dynload/_ctypes.cpython-39-darwin.so)
```
As expected, we get an import error, which explains why `ctypes.util.find_library()` always returns None on MacOS Big Sur.

### Why find_library works on /usr/bin/python3
_dyld_shared_cache_contains_path seems to exist on both the Catalina and Big Sur versions of Python 3.8.2
```sh
tobias@Catalina ~ % /usr/bin/python3 -c 'from _ctypes import _dyld_shared_cache_contains_path'
```
```sh
tobias@BigSur ~ % /usr/bin/python3 -c 'from _ctypes import _dyld_shared_cache_contains_path'
```
