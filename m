From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enabling joycond forces the use of hid-nintendo dkms module (when it could use new mainline module)
Date: Sun, 13 Mar 2022 00:20:24 +0000
Message-ID: <163929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163929
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`joycond` is a daemon that requires the `hid-nintendo` kernel module to work. [Its NixOS module](https://github.com/NixOS/nixpkgs/blob/1af6417b8693fc4ce400269cc2594b41db66f1c9/nixos/modules/services/hardware/joycond.nix) thus enables the `hid-nintendo` dkms module. However, the `hid-nintendo` module has been mainlined into the kernel since version 5.16, which means that the dkms module is not needed anymore, and it will probably not get the updates that the mainline module gets (like [this one](https://github.com/torvalds/linux/commit/fe23b6bbeac40de957724b90a88d46fb336e29a9)), but setting `services.joycond.enable` to true will still install the dkms module, overriding the mainline one. Even if the dkms module was still updated, it still should be user choice which one to use.

The solution to this is either:

- Enabling the joycond deamon doesn't install any kernel module. For those who use kernels older than 5.16 and relied only on enabling `joycond` to use their gamepad (instead of `boot.extraModulePackages = [ kernelPackages.hid-nintendo ];`), it will suddenly stop working;
- Enabling `joycond` enables the dmks module only on kernels older than 5.16. This way there will be no breakage, but I wonder whether something that enables some optional extra features for accessories (joycond) should also enable the main thing to make them work in the first place (the kernel module).

~Note that, before 8aae7afa3ea0244722202b99c9e6813da462362d is merged (it's on staging as of now), rumble will not work with mainline module, but it will work on the dkms module. When it's merged, it will work on both.~ It's on master now.

### Notify maintainers

@IvarWithoutBones

---
GitHub: https://github.com/NixOS/nixpkgs/issues/163929
