From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt6: broken on darwin
Date: Sun, 15 Jan 2023 12:47:24 +0000
Message-ID: <210905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210905
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build *qt6.qtbase*

### Build log
```
error: Package ‘mtdev-1.1.6’ in /Users/weijiawang/Projects/nixpkgs/pkgs/development/libraries/mtdev/default.nix:14 is not supported on ‘aarch64-darwin’, refusing to evaluate.
```
### Additional context

The regression is due to #192057, which forgot to maintain the `stdenv.isLinux` guard on darwin. While it is straightforward to fix the aarch64-darwin build, it isn't enough for x86_64-darwin due to #210861.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210905
