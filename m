From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python rounds down atime_ns and mtime_ns to the nearest microsecond on macOS
Date: Sun, 31 Oct 2021 12:15:18 +0000
Message-ID: <143987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143987
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Executing the python code
```py
import os
import tempfile
a = tempfile.mkdtemp()
os.utime(a, ns=(12, 34))
os.stat(a).st_mtime_ns
os.rmdir(a)
```
with Python 3.9 on macOS shows an mtime (`st_mtime_ns`) of 0 ns when it should be 34 nanoseconds. When replacing 34 with 999, `st_mtime_ns` is still 0 but when replacing it with 1000 or 1001, `st_mtime_ns` is 1000.
This does not happen with Python 3.9 installed via Homebrew, where the timestamp correctly keeps the 1 nanosecond resolution.
Changing the file path from using `tempfile.mkdtemp()` to hardcoding a path to a file in the home directory does not change anything.
The Nixpkgs Python version shows this behaviour on two different macOS installations.
On Linux this works correctly when using Python from Nixpkgs.
I determined that `os.utime()` causes the problem while `os.stat()` works correctly.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use macOS
2. Execute `nix-shell -p python3`
3. Execute `python3`
4. Copy & paste the above python code
5. See that `st_mtime_ns` is 0 instead of 34.

### Expected behavior
I expect `os.utime()` to have nanosecond resolution as with the Homebrew version and on Linux.

### Additional context
This causes a test failure with the latest (unreleased) master version of kitty: https://github.com/kovidgoyal/kitty/issues/4175.


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.7`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.5pre20211007_844dd90`
 - channels(user): `"nixpkgs-21.11pre325602.51acb65b302"`
 - nixpkgs: `/Users/user/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143987
