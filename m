From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to enable `btqca` linux kernel driver module
Date: Wed, 02 Dec 2020 19:04:22 +0000
Message-ID: <105720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105720
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I am attempting to build the linux kernel with the [`btqca` module](https://github.com/torvalds/linux/blob/master/drivers/bluetooth/btqca.c) in order to enable bluetooth on my Dell XPS 13 9310. An Ubuntu user with the same machine mentioned their bluetooth was working and [kindly shared](https://github.com/NixOS/nixos-hardware/pull/207#issuecomment-727860836) the relevant parts of their `dmesg` and `lsmod` output to confirm that this is provided via `btqca`. It looks like [Arch also includes this by default](https://git.archlinux.org/svntogit/packages.git/tree/trunk/config?h=packages/linux#n1930), however it appears that NixOS does not.

Here's what I've added to my configuration in order to try to include and enable the module:

```nix
{ lib, pkgs, ... }: {

  # ...

  # Enable the `btqca` module in the linux kernel.
  boot.kernelPatches = [
    {
      name = "enable-qca6390-bluetooth";
      patch = null;
      extraConfig = ''
        BT_QCA m
      '';
    }
  ];

  # Enable the bluetooth driver for the QCA6390.
  boot.kernelModules = [ "btqca" ];
}
```

However, when running `sudo nixos-rebuild build`, I run into the following error early in the kernel build process:

```
error: unused option: BT_QCA
```

This is with `linuxPackages_testing`. I also tried building a local clone of the `5.10-rc4`, as well as `5.4` and observed the same error.

I'm sure I must be missing something or doing something wrong, but I've been struggling to find any info on the issue. 

**To Reproduce**

Add the patch above to your nix configuration and run `sudo nixos-rebuild build`.

**Expected behavior**

The linux kernel would build successfully with the added `btqca` module included.

**Additional context**

I have also opened a forum post [here](https://discourse.nixos.org/t/trouble-enabling-the-btqca-driver-module-in-the-linux-kernel-using-kernelpatches/10316) in case the issue is better discussed there.

The work is a part of this https://github.com/NixOS/nixos-hardware/pull/207 - an attempt to write a nixos-hardware expr for the Dell XPS 13 9310.

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.0-rc5, NixOS, 21.03pre255513.8ee7c2505f9 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"nixos-21.03pre255513.8ee7c2505f9, home-manager-20.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105720
