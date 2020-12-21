From: "foolnotion" <foolnotion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixos-rebuild fails when trying to build a custom kernel as per wiki instructions
Date: Mon, 21 Dec 2020 20:57:07 +0000
Message-ID: <107346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107346
X-GitHub-Login: foolnotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Following instructions in the [wiki](https://nixos.wiki/wiki/Linux_kernel#Booting_a_kernel_from_a_custom_source) to build a custom kernel should work as expected.

**To Reproduce**
Steps to reproduce the behavior:
1. Add custom build instructions to `configuration.nix`:
```bash
boot.kernelPackages = let
            linux_5_10_pkg = { fetchurl, buildLinux, modDirVersionArg ? null, ... } @ args:
                buildLinux (args // rec {
                    version = "5.10.1";

                    modDirVersion = if (modDirVersionArg == null) then builtins.replaceStrings ["-"] [".0-"] version else modDirVersionArg;

                    src = fetchurl {
                        url = "https://cdn.kernel.org/pub/linux/kernel/v5.x/linux-${version}.tar.xz";
                        sha256 = "ed1661128c9bd3e8c9f55e345f715b90fefcf6b127c77e0286773242e7a14e5c";
                    };

                    kernelPatches = [];

                    extraMeta.branch = "5.10.1";

                } // (args.argsOverride or {}));

            linux_5_10 = pkgs.callPackage linux_5_10_pkg{};
        in
            pkgs.recurseIntoAttrs (pkgs.linuxPackagesFor linux_5_10);
```

2. Run `sudo nixos-rebuild test`

**Expected behavior**
The new kernel builds successfully and is added to the boot options.

**Actual behavior**
Failure to build derivation due to:
```bash
... kernel actually builds successfully...
make[1]: Leaving directory '/nix/store/6wcs6cs8z7xrb3b65j6xwqgbb37d9nbh-linux-5.10.1-dev/lib/modules/5.10.1/build'
chmod: missing operand after 'u-w'
Try 'chmod --help' for more information.
builder for '/nix/store/pvg4sy2a8mkdv9awn2h68yh2s85gjprl-linux-5.10.1.drv' failed with exit code 123
cannot build derivation '/nix/store/0yjvrsmzv5kmrz5jnjw4jc2y5r2y0fa2-firmware.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/61rzvix81a7qf5inppin50djdkcl02hp-kernel-modules.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dpdk0r1cwjrpqi7dp9yr4w04hly75aca-linux-5.10.1-modules.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nm4wnvhadap4hdhc2mjhgdh1sk6sx701-etc-nixos.conf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6qfv98cbcm68zgfv1iscnr9m97l7k64v-linux-5.10.1-modules-shrunk.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/skr0g7h65x7vgh8i2a8ag4rx724m74ia-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/h90rb1hqjghyzwmipg4alk3wdhklscgj-stage-1-init.sh.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2z43b5yj71jgwpks1n15q9ylv3yyl3bj-initrd-linux-5.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/an8lvx49a0j3py65hi7ixwfqaqsvy6jj-nixos-system-jaghut-20.09.2338.3d2d8f281a2.drv': 5 dependencies couldn't be built
error: build of '/nix/store/an8lvx49a0j3py65hi7ixwfqaqsvy6jj-nixos-system-jaghut-20.09.2338.3d2d8f281a2.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107346
