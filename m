From: "cyber-murmel" <cyber-murmel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cross compiling Python `libgpiod` for Raspberry Pi fails
Date: Mon, 28 Mar 2022 08:58:59 +0000
Message-ID: <166049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166049
X-GitHub-Login: cyber-murmel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Cross compiling Python `libgpiod` for Raspberry Pi fails with
```
checking for a Python interpreter with version >= 3.0... none
```

### Steps To Reproduce
Steps to reproduce the behavior:
```bash
# build from current master (Mon Mar 28 08:55:41 AM UTC 2022)
nix-build https://github.com/NixOS/nixpkgs/archive/e801b16.tar.gz -A pkgsCross.raspberryPi.python3Packages.libgpiod
```

### Expected behavior
A successful build of the package with Python support.

### Screenshots
![image](https://user-images.githubusercontent.com/30078229/160361899-184963b5-c95a-48a3-b144-88ce6144f7da.png)

### Additional context
```bash
# same problem with 21.11
nix-build https://github.com/NixOS/nixpkgs/archive/nixos-21.11.tar.gz -A pkgsCross.raspberryPi.python3Packages.libgpiod
```

### Notify maintainers
@expipiplus1
@ryantm
@jonringer

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.106, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(marble): `"nixos-unstable-22.05pre356180.d5f23787297"`
 - channels(root): `"nixos-21.11.336646.d2caa937753"`
 - channels(work): `"nixos-unstable-21.11pre328987.c935f5e0add"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166049
