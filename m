From: "lwestlund" <lwestlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lutris fails with `No such file or directory` when installing something
Date: Sat, 11 Sep 2021 09:08:47 +0000
Message-ID: <137367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137367
X-GitHub-Login: lwestlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am unable to install anything in Lutris, where it fails with `No such file or directory` on at least

 - `~/.local/share/lutris/runners/wine/lutris-fshack-6.14-3-x86_64/bin/wine`
 - `~/.local/share/lutris/runners/wine/lutris-fshack-6.14-3-x86_64/bin/wineserver`
 - `~/.local/share/lutris/runtime/p7zip/7z`

even though those executables are present on my system.

My research on this tells me that the error produced is a bit misleading, as the root cause is that the binary is trying to use for example `/lib/ld-linux.so.2` and that obviously does not exist on NixOS.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install `lutris-unwrapped`
2. run `lutris`
3. try to install anything.

### Expected behavior
The lutris installer to finish successfully, or at least not error on what is described here.

### Screenshots
N/A

### Additional context
I am aware that [patchelf](https://github.com/NixOS/patchelf) can be used to fix this kind of thing, the question is if every user is expected/have to do this manually or if it could be done when installing the `lutris-unwrapped` package. Or did I miss something? I am rather new to NixOS after all.

### Notify maintainers
@Chiiruno 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.62, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210802_47e96bb`
 - nixpkgs: `/nix/store/yfjhaanny02sk592mnw2ddr87qalki49-source`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - lutris-unwrapped
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137367
