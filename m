From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allowing NixOS VM's to be run on macOS
Date: Sun, 10 Jan 2021 22:18:10 +0000
Message-ID: <108984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108984
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

People using macOS currently can't _interactively_ run NixOS VM's as described e.g. [here](https://www.haskellforall.com/2020/11/how-to-use-nixos-for-lightweight.html), even with a remote Linux builder. In this issue I'm describing some ways in how that could be made to work. Note that speed is important as well, so `kvm`/`hvf` and co. should be used if possible.

Relevant issue is https://github.com/NixOS/nixpkgs/issues/64578. Ping @zupo @matthewbauer @nmattia @roberth. Any pointers/help with this is appreciated.

This issue is sponsored by [Niteo](https://niteo.co/) :)

## Using qemu directly (doesn't work)

With [this change](https://github.com/Infinisil/nixpkgs/commit/4d244410ee0f3e3ece5494533217bbafbd95d9b3) it's possible to build a NixOS VM run script that is executable on macOS (note that this requires a remote Linux builder)
```
$ nix-build '<nixpkgs/nixos>' \
  --argstr system x86_64-linux \
  --arg configuration '{ virtualisation.qemu.pkgs = import <nixpkgs> { system = "x86_64-darwin"; }; }' \
  -A vm \
  -I nixpkgs=https://github.com/infinisil/nixpkgs/archive/4d244410ee0f3e3ece5494533217bbafbd95d9b3.tar.gz
/nix/store/2a7cbyp9xp12ddc4lxb4h93dxa5yfndy-nixos-vm
```
However running the VM doesn't actually work:
```
$ result/bin/run-nixos-vm                                                          
qemu-system-x86_64: -virtfs local,path=/nix/store,security_model=none,mount_tag=store: There is no option group 'virtfs'
qemu-system-x86_64: -virtfs local,path=/nix/store,security_model=none,mount_tag=store: virtfs support is disabled
```
This is because qemu doesn't support virtfs on macOS.

It [was suggested](https://github.com/NixOS/nixpkgs/issues/64578#issuecomment-668102681) that [this patch](https://patchwork.kernel.org/patch/10468143/) could be used to make it support virtfs. This was attempted [here](https://github.com/Infinisil/nixpkgs/commit/57562282ab34fc44a492f32a13939d77e29d0d9b), however the build doesn't succeed:
```
$ nix-build https://github.com/infinisil/nixpkgs/archive/57562282ab34fc44a492f32a13939d77e29d0d9b.tar.gz -A qemu
[...]
fsdev/virtfs-proxy-helper.c:16:10: fatal error: 'sys/fsuid.h' file not found
#include <sys/fsuid.h>
         ^~~~~~~~~~~~~
1 error generated.
make: *** [/private/var/folders/l6/7v9ppmg12q90382m246y3g5c0000gn/T/nix-build-qemu-5.1.0.drv-0/qemu-5.1.0/rules.mak:69: fsdev/virtfs-proxy-helper.o] Error 1
make: *** Waiting for unfinished jobs....
builder for '/nix/store/z8mkhjvaz3r7dixv94c1jprwx8gvl0gh-qemu-5.1.0.drv' failed with exit code 2
error: build of '/nix/store/z8mkhjvaz3r7dixv94c1jprwx8gvl0gh-qemu-5.1.0.drv' failed
```
Attempting to remove all the missing header files from `virtfs-proxy-helper.c`, including `<sys/fsuid.h>`, `<sys/vfs.h>`, `<linux/fs.h>` and `<cap-ng.h>` just leads to compilation errors, seemingly indicating that this is a Linux-only functionality.

[This page](https://wiki.qemu.org/Documentation/9psetup#Starting_the_Guest_directly) however mentions that:

> FSDRIVER: Either "local", "proxy" or "synth". This option specifies the filesystem driver backend to use. In short: you want to use "local". In detail:
> - local: Simply lets QEMU call the individual VFS functions (more or less) directly on host.
> - proxy: this driver was supposed to dispatch the VFS functions to be called from a separate process (by virtfs-proxy-helper), however the "proxy" driver is currently not considered to be production grade.

And indeed, the `run-nixos-vm` script only uses `local`, quoting the script:
```
-virtfs local,path=/nix/store,security_model=none,mount_tag=store \
-virtfs local,path=$TMPDIR/xchg,security_model=none,mount_tag=xchg \
-virtfs local,path=${SHARED_DIR:-$TMPDIR/xchg},security_model=none,mount_tag=shared \
```
Attempting to not compile that tool with [this commit](https://github.com/Infinisil/nixpkgs/commit/5ed493ed6ae957aa510d5292eb373b8b1f4a3db1) however also doesn't work, failing again on seemingly Linux-specific headers:
```
$ nix-build https://github.com/infinisil/nixpkgs/archive/5ed493ed6ae957aa510d5292eb373b8b1f4a3db1.tar.gz -A qemu
[...]
/private/var/folders/l6/7v9ppmg12q90382m246y3g5c0000gn/T/nix-build-qemu-5.1.0.drv-0/qemu-5.1.0/fsdev/file-op-9p.h:19:10: fatal error: 'sys/vfs.h' file not found
#include <sys/vfs.h>
         ^~~~~~~~~~~
1 error generated.
make: *** [/private/var/folders/l6/7v9ppmg12q90382m246y3g5c0000gn/T/nix-build-qemu-5.1.0.drv-0/qemu-5.1.0/rules.mak:69: fsdev/qemu-fsdev.o] Error 1
builder for '/nix/store/zfnmaj3jh16x2qlryzyf3m2gy3zcww53-qemu-5.1.0.drv' failed with exit code 2
error: build of '/nix/store/zfnmaj3jh16x2qlryzyf3m2gy3zcww53-qemu-5.1.0.drv' failed
```
So it seems that qemu just doesn't support virtfs on macOS.

## Using libvirt (might work)

Above qemu documentation also has [this section](https://wiki.qemu.org/Documentation/9psetup#Starting_the_Guest_using_libvirt), which describes how the same can be achieved with [`libvirt`](https://libvirt.org/). While I believe that underneath it just uses qemu as well, there might be some additional libvirt magic happening. And it seems that macOS Mojave [supports virtio-9p](https://www.kraxel.org/blog/2019/06/macos-qemu-guest/), in which post the author also uses libvirt successfully.

Currently the NixOS VM runner just [passes arguments to qemu](https://github.com/NixOS/nixpkgs/blob/07f8292f88f87222b67d2eea7665ab3115aa7512/nixos/modules/virtualisation/qemu-vm.nix#L154-L166). In order to use libvirt we'll have to transform all these arguments to the libvirt equivalent in its [XML configuration](https://libvirt.org/format.html). There even is a libvirt [page describing the equivalent of qemu arguments](https://wiki.libvirt.org/page/QEMUSwitchToLibvirt), which will be very useful. There is also the `virsh domxml-from-native qemu-argv` command which can supposedly do this transformation automatically, though I didn't have any success with it yet.

In above-linked document describing qemu argument equivalents, the `-virtfs` (or the `-fsdev` and `-device` options it's a shorthand for) option is notably missing. This should be replaced with a `<filesystem>` section as described in the qemu documentation link above.

It would be a good idea to first manually create a libvirt configuration and verifying that it works on a NixOS VM. libvirt has a graphical interface which could also be used.

More relevant links:
- [libvirt](https://libvirt.org/news.html#v6-9-0-2020-11-02) supports `virtio-9p` since version 6.9.0
- [haxm](https://github.com/intel/haxm) might be needed for the end result to be fast
- `virtio-9p` can be slow. There is a faster replacement [`virtio-fs`](https://virtio-fs.gitlab.io/). However as far as I know, macOS doesn't have a driver for that.
- [A blogpost](https://www.naut.ca/blog/2020/08/26/ubuntu-vm-on-macos-with-libvirt-qemu/) describing how to use libvirt on macOS to start an Ubuntu VM
- The [NixOS Wiki page on libvirt](https://nixos.wiki/wiki/Libvirt)

## Removing the need for filesystem mapping (might work)

The main reason this `-virtfs` argument is used at all is so that the guest machine in the VM can access the host machines `/nix/store`, which is where the whole system that the guest runs resides in.

An alternate approach however could be to create a `/nix/store` image that can be used by qemu as the `/nix/store` directly, therefore not depending on this filesystem mapping to the host.

See the various `make-*` files in https://github.com/NixOS/nixpkgs/tree/master/nixos/lib, which could be useful for this

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108984
