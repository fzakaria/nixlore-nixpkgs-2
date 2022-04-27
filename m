From: "graysonhead" <graysonhead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS: Bluetooth not working (seems to be a bluez issue)
Date: Wed, 27 Apr 2022 05:36:02 +0000
Message-ID: <170573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170573
X-GitHub-Login: graysonhead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I just recently set up my laptop using nixos-unstable. When I set `hardware.bluetooth.enable = true;` and run `nixos-rebuild`, I get the following error.

```
Apr 27 00:05:37 deckchair systemd[1]: Starting Bluetooth service...
Apr 27 00:05:37 deckchair systemd[161067]: bluetooth.service: Failed to set up mount namespacing: /run/systemd/unit-root/var/lib/bluetooth: No such file or directory
Apr 27 00:05:37 deckchair systemd[161067]: bluetooth.service: Failed at step NAMESPACE spawning /nix/store/cpswxwgcbxfbqydiya4xkcdwx3ndawyr-bluez-5.64/libexec/bluetooth/bluetoothd: No such file or directory
Apr 27 00:05:37 deckchair systemd[1]: bluetooth.service: Main process exited, code=exited, status=226/NAMESPACE
Apr 27 00:05:37 deckchair systemd[1]: bluetooth.service: Failed with result 'exit-code'.
Apr 27 00:05:37 deckchair systemd[1]: Failed to start Bluetooth service.
```

It looks like when my system built the bluez derivation, `bluetoothd` is missing.

I did find a similar [issue](https://github.com/NixOS/nixpkgs/issues/39937), in the bluez project, but it seems unrelated to this specific issue, although strikingly similar.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Nixos
2. Set `hardware.bluetooth.enable = true;`
3. Run `nixos-rebuild switch` 

### Expected behavior
Bluetooth service starts and bluetooth devices are usable.

### Notify maintainers
@ryantm (I didn't see any maintainers for Bluez in the metadata and your bot was the last to touch bluez)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[grayson@deckchair:~/nixos-configs]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/lqslhy9ywfxkhipy28sm9qprlmb7dlm8-nix-info
copying path '/nix/store/lqslhy9ywfxkhipy28sm9qprlmb7dlm8-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.34, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170573
