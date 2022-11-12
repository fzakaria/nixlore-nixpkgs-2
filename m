From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: enabling virtualisation.useBootLoader causes the VM to hang
Date: Sat, 12 Nov 2022 07:40:32 +0000
Message-ID: <200810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200810
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Enabling the `virtualisation.useBootLoader` option when creating a VM causes the VM to hang during boot.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Download the flake.nix from this [gist](https://gist.github.com/djacu/9cd2f6982146c197e6e0cacdbeb3aee4)
2. `nix build .#test-vm`
3. `./result/bin/run-nixos-vm`

### Expected behavior
The VM should start and log into the nixos user.

### Screenshots
Copied from the terminal. It hangs at "Booting from Hard Disk..."

```shell
SeaBIOS (version rel-1.16.0-0-gd239552ce722-prebuilt.qemu.org)


iPXE (http://ipxe.org) 00:03.0 CA00 PCI2.10 PnP PMM+BFF90E30+BFEF0E30 CA00
                                                                               


Booting from Hard Disk...

```

### Additional context
The gist provided has graphics mode turned off but it doesn't matter. Hangs whether in graphical or terminal mode.

### Notify maintainers
No maintainers so tagging people who touched this config option.
@edolstra 
@nh2 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.0-131-generic, Linux Mint, 20.3 (Una), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/200810
