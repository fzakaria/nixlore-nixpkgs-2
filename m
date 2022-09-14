From: "duhruh" <duhruh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Provide pxe boot artifacts
Date: Wed, 14 Sep 2022 18:29:48 +0000
Message-ID: <191222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191222
X-GitHub-Login: duhruh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm attempting to install nixos via pxe boot along with other automation and though this is a great project I think it's missing 2 critical components to make this process easy.

1. providing the bzImage/initrd/ipxe/etc artifacts
   * I found https://nixos.wiki/wiki/Netboot but having to manually maintain/build these every time I would want to update is a pain, 
     providing them as build artifacts along side the ISO's you already provide would really alleviate this burden.
2. Having some sort of cloud init boot hook
   *  When attempting to automate the network booting and automate the install process, having to find a way to hook into the boot 
       stages to partition and mount the drives is a hassle, cloud init solves this part pretty well but from what i can tell goes outside of the nix way of doing things.

**Describe the solution you'd like**
Having some sort of boot command hook that points to a config file that could partition/mount/and install the os would be great, possibly in the nix configuration syntax.

also adding the ability to pass a device to `nixos-install` something like `nixos-install -d /dev/sda1` and having that format, mount, run  `nixos-generate`, and install  would be nice to shorten the whole process.

**Additional context**
I should emphasize that I am no expert here, and have no idea what i'm doing. So there are probably some boot options or workarounds I missed here. This is mainly me trying to interpret the [nixos manual](https://nixos.org/manual/nixos/stable/index.html) and get that working with https://matchbox.psdn.io/ on my own homelab (yes i'm one of those crazy people)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/191222
