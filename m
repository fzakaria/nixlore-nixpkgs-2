From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: binfmt does not clear `/run/binfmt/` after removing emulation
Date: Mon, 02 May 2022 18:02:53 +0000
Message-ID: <171294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171294
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
binfmt does not clear `/run/binfmt/` after removing emulation

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `boot.binfmt.emulatedSystems = [ "armv7l-linux" ];` to `/etc/nixos/configuration.nix`
2. `nixos-rebuild switch`
3.
```console
[root@nixos:~]# ls -al /run/binfmt/
total 4
drwxr-xr-x  2 root root  60 May  2 17:45 .
drwxr-xr-x 23 root root 620 May  2 17:46 ..
-rwxr-xr-x  1 root root 158 May  2 17:45 armv7l-linux
```
4. Remove line `boot.binfmt.emulatedSystems` from `/etc/nixos/configuration.nix`
5. `nixos-rebuild switch`
6.
```console
[root@nixos:~]# ls -al /run/binfmt/
total 4
drwxr-xr-x  2 root root  60 May  2 17:45 .
drwxr-xr-x 23 root root 620 May  2 17:46 ..
-rwxr-xr-x  1 root root 158 May  2 17:45 armv7l-linux
```
### Expected behavior
It should remove `/run/binfmt/armv7l-linux` after rebuilding.

### Notify maintainers
@matthewbauer

### Metadata
```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 5.17.3, NixOS, 22.05 (Quokka), 22.05.20220425.6a32390`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171294
