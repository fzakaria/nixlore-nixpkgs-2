From: "XaydBayeck" <XaydBayeck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Udisk2 config need be changed
Date: Mon, 17 Jul 2023 10:04:21 +0000
Message-ID: <243944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243944
X-GitHub-Login: XaydBayeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The links in  `libblockdev/conf.d` has been broken.
Them link from `${pkgs.libblockdev}/etc/libblockdev/conf.d/*`, but in fact should be `${pkgs.libblockdev}/etc/3/libblockdev/conf.d/*`

### Steps To Reproduce
Steps to reproduce the behavior:
1. write `services.udisk2.enable = true` in your NixOS configuration.
2. rebuild your NixOS
3. check the `udisk2.service`
4. check `journalctl -xeu udisks2.service`, you will be told an error when opening `conf.d`
5. check the links in `/etc/static/libblockdev/conf.d`
![图片](https://github.com/NixOS/nixpkgs/assets/47596385/5b8658da-1836-45d0-932b-be4e016bd7a0)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.2-zen1, NixOS, 23.11 (Tapir), 23.11.20230712.2de8efe`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(sid): `"nixos"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243944
