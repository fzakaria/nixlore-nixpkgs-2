From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python application spends 5s on importing modules: it doesn't attempt to load pyc files
Date: Fri, 30 Jul 2021 06:23:41 +0000
Message-ID: <132023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132023
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`numberstation` on my Pinephone takes ~7 seconds to load. Profiling shows ~5s of this is importing modules.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Modify the wrapped numberstation script to run with `python -X importtime [...]`, and name the script `prof.sh`: https://paste.debian.net/1206021/
2. Execute:
```
$ ./prof.sh 2> importtimes.log
$ cat importtimes.log  | awk '{print $3}' | grep -E '^[0-9]+$' | awk '{sum += $1} END {print sum }'

5224074
```
i.e. this application spends 5s on imports.

https://pastebin.ubuntu.com/p/t9z6cXyXrD/ is my importtimes.log

### Expected behavior
I expected this importtimes to take <1-2s.

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels/nixos' does not exist, ignoring
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels/nixos' does not exist, ignoring
 - system: `"aarch64-linux"`
 - host os: `Linux 5.13.0, NixOS, 21.11pre-git (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.14`
 - channels(root): `"nixpkgs-21.11pre302356.2489eb5e451"`
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels/nixos' does not exist, ignoring
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132023
