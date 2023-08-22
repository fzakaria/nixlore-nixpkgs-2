From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Quickemu - Unable to Start/Install MacOS Virtual Machine
Date: Tue, 22 Aug 2023 22:44:55 +0000
Message-ID: <250849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250849
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
As a result of a recent update, Quickemu MacOS VM's now fail to start and crash. This is a NixOS issue as everything is working properly on my other device running on Arch Linux. Quickemu nor QEMU have been updated in Nixpkgs within the last month, so it looks to be some dependency that is breaking in NixOS.

Windows VM's still work fine.

### Steps To Reproduce
1. install quickemu
2. run the following in terminal
```bash
quickget macos catalina
quickemu --vm macos-catalina.conf --display spice
```
4. After the QEMU window opens, use cursor keys and enter key to select the `macOS Base System`
5. MacOS boot up will crash after a few seconds (~30)

### Expected behavior
MacOS will boot up successfully.

### Screenshots
Hangs at this step
![2023-08-22_23-40](https://github.com/NixOS/nixpkgs/assets/112912585/870d0523-44be-465d-9278-17b71cd5d5c9)

Then crashes like so
![2023-08-22_17-39](https://github.com/NixOS/nixpkgs/assets/112912585/0cb15a90-73b6-42d5-a1c5-032a47c9c009)

### Additional context
This is using the latest version of nixos-unstable. This has broken within the last month as August 1 was the last time I updated my flake inputs.

Works in rev `0368b2615773d63b96fd24947f9d4ea65d7f52ad` (nixpkgs-unstable) (August 1)

### Notify maintainers

@FedX-sudo (listed as maintainer of quickemu)

### Metadata
It shows my nixpkgs channel as "nixos" but I am using "nixos-unstable" in my system flake.nix.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.11, NixOS, 23.11 (Tapir), 23.11.20230821.91a22f7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

### Things I've tried (with no luck)
- Downgrade QEMU from 8.0.3 to 8.0.2
- Downgrade Quickemu from 4.8 to 4.7
- Downgrade kernel from 6.4.11 (latest) to 6.1.46 (lts)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250849
