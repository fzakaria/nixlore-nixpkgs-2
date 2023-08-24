From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kernel Lockdown is not enabled
Date: Thu, 24 Aug 2023 12:56:05 +0000
Message-ID: <251159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251159
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When running `fwupdmgr security --force` on NixOS machines, I get a HSI runtime issue due to:
```
Linux kernel lockdown:         Failed
```
Looking at fwupdmgr doc (https://fwupd.github.io/libfwupdplugin/hsi.html#org.fwupd.hsi.Kernel.Lockdown), it looks like an interesting security mechanism introduced in Linux 5.4.

This problem has also been mentioned by @RaitoBezarius at https://nixos.paris/@raito/109671619222293620, but I see no corresponding opened issue in nixpkgs.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `services.fwupd.enable = true;` to NixOS configuration,
2. Run `fwupdmgr security --force`,
3. Observe

### Expected behavior

Kernel lockdown should be available.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.45, NixOS, 23.05 (Stoat), 23.05.20230817.53baed0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05, nixos-unstable"`
 - channels(erdnaxe): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/251159
