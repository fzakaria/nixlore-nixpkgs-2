From: "larsr" <larsr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: transmission on macOS fails with dyld: Library not loaded: libnatpmp.1.dylib
Date: Tue, 15 Mar 2022 09:57:24 +0000
Message-ID: <164240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164240
X-GitHub-Login: larsr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

On macOS (Darwin), running transmission-cli fails

### Steps To Reproduce
Steps to reproduce the behavior:
```
$ nix-shell -p transmission
$ transmission-cli
dyld: Library not loaded: libnatpmp.1.dylib
  Referenced from: /nix/store/zmbizqq1x1rs7anq9597glfls29mr7ra-transmission-3.00/bin/transmission-cli
  Reason: image not found
Abort trap: 6
```
### Expected behavior

The expected behavior is to print out help text like this
```
$ transmission-cli
transmission-cli 3.00 (0)
A fast and easy BitTorrent client

Usage: transmission-cli [options] <file|url|magnet>

Options:
 -h  --help                          Display this help page and exit
...
```
### Additional context

This is not a problem due to `transmission` but rather due to how `libnatpmp` is built.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.1.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4`
 - channels(larsr): `"nixpkgs-22.05pre356557.74b10859829"`
 - nixpkgs: `/Users/larsr/nixpkgs` 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/164240
