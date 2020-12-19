From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: generating multiple configurations and boot entries with a single rebuild
Date: Sat, 19 Dec 2020 12:50:31 +0000
Message-ID: <107198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107198
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a way to generate several different and labeled configurations that can be selected at boot time, with a single invokation of ``nixos-rebuild`` or ``nixops deploy``?

The reason I want to do that is I need to run Windows software that requires a powerful discrete GPU. Since that so-called "operating system" is basically unmanageable without a VM, I'm using libvirt with VFIO PCIe passthrough for the discrete GPU, which is surprisingly trouble-free (with a AMD GPU - reportedly NVIDIA actively blocks virtualization unless you buy the premium cards).
For more convenience, I would like to select at boot time whether I want the discrete GPU allocated to the Linux desktop, or turned into a VFIO device (``nixos-rebuild``ing every time is somewhat annoying and requires root). This is mostly a bunch of kernel options, though it would be nice to also have libvirt disabled and not attempting to boot Windows when the discrete GPU is allocated to the Linux desktop.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107198
