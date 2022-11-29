From: "jhvst" <jhvst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: makeInitrdNG: malformed squashfs images when filesize exceeds 2GB
Date: Tue, 29 Nov 2022 13:09:36 +0000
Message-ID: <203593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203593
X-GitHub-Login: jhvst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If you create initrd files over 2GB, for example, with [this configuration](https://github.com/jhvst/nix-config/blob/main/nvidia.nix) and try to boot it, the bootup will fail when mounting the squashfs image in init-1-stage with an error `squashfs error unable to read id index table`. As suggested, e.g., by #26230, this is indeed caused by data corruption. However, the corruption does _not_ happen in transport, it happens when creating the initrd. Furthermore, and what's the real bug, is that the data corruption only happens when the resulting initrd exceeds 2GB in size. The data corruption can be verified by comparing the `sha256sum` of the squashfs images: first on the computer that build the image (i.e., from nix store path echoed on the final parts of the build process), and then on the computer that tries to boot the image from the initrd root folder in emergency shell. The files will be exact in size, but differ in their hash signature. If one is to use the emergency shell to fetch the squashfs image from the nix store and manually initialize init-2-stage, the OS will boot successfully.

### Steps To Reproduce
Steps to reproduce the behavior:

1. Build an initrd file which exceeds 2GB in size. For example, [with my configuration](https://github.com/jhvst/nix-config/blob/main/nvidia.nix) run `nix-build -A pix.ipxe nvidia.nix -I home-manager=https://github.com/nix-community/home-manager/archive/master.tar.gz -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/refs/heads/nixos-unstable.zip`. Alternatively, you can [download a pre-built version of mine](http://boot.ponkila.com/initrd).
2. Either modify the `kernelModules` in the Nix config file to include drivers necessary you to fetch the original squashfs image. This would be keyabord, filesystem drivers, and/or network drivers. Alternatively, you can [download a kernel that I used](http://boot.ponkila.com/phasedKernel).
3. Ensure you are running latest Linux kernel _on your current system_. We are going to use kexec, which only recently supports files over 2GB in size. `linux_latest` from nixpkgs will do.
4. In the result folder from step 2, you will find a file called `kexec-boot`. If you modified the Nix configuration file to include kernelModules for your system, you can execute this script. If you decided to use my prebuilt images, run `kexec --load phasedKernel --initrd=initrd -c "boot.shell_on_fail"`. Then, when you are ready to halt the system, run `kexec -e`.
5. During the bootup, you should see the squashfs error described. Press `f` for emergency shell. Then, you will find the malformed squashfs from the root folder. Check its `sha256sum`. This should differ from your self-built image, or the file at http://boot.ponkila.com/squashfs.img.  Bug reproduced. Done.
6. You can continue with the bootup process by acquiring the original squashfs image used in the built process. I store mine [here](http://boot.ponkila.com/squashfs.img). With the original squashfs acquired, delete the one found from initrd, and rename the downloaded/mounted squashfs with the same name as the original file. Then, run `./init` or prepare the filesystem manually to eventually launch `switch_root`. [You can refer to this document for more details](https://github.com/jhvst/jhvst.github.io/blob/main/ramdisk.md). Finally, the OS will boot successfully.

### Expected behavior

I expect it's fine if my initrd is over 2GB. Currently, it's not: I'm unable to boot. Kexec shows that this is not BIOS related issue.

### Screenshots
N/A

### Additional context

[I wrote more details here](https://github.com/jhvst/jhvst.github.io/blob/main/ramdisk.md). I have triaged this issue a lot, from cancelling out BusyBox issues, to UEFI compatibility, to RAM running out, and to kernel configuration issues with tmpfs files over 2GB. I have looked at the current implementation of the [`makeInitrdNG`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/build-support/kernel/make-initrd-ng), which I _believe_ is at least related to the bug, but I cannot see how this issue could arise from the current Rust code. This bug does not seem to be an issue with any of the userspace or kernel code, hence, it's specific to the way the images are built on Nix.

This issue is probably not very high in priority -- in practice, the 2GB limit can be circumvented by modifying the init-1-stage script to download a rootfs over the Internet, much like what is done in reproducing this bug. However, I don't think this issue should exist unless there is something awry happening in the initrd build process, hence, should probably taken a look at.

### Notify maintainers

@dasJ @elvishjerricco @k900 @lheckemann

### Metadata

N/A

---
GitHub: https://github.com/NixOS/nixpkgs/issues/203593
