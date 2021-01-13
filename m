From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-5.4.88-modules (aarch64) fails, blocking nixos-unstable
Date: Wed, 13 Jan 2021 11:39:12 +0000
Message-ID: <109252.c759393081@nixpkgs.nixlore.dev>
In-Reply-To: <109252@nixpkgs.nixlore.dev>
References: <109252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109252#issuecomment-759393081
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Update:** Ok, so I got a bit confused by the Hydra UI as e.g. https://hydra.nixos.org/build/135057055 states "System: x86_64-linux" but the failing build is from an `aarch64-linux` machine (`e2da2215`). I guess this is because we don't have a dedicated channel for AArch64.

In any case as long as the failure only occurs on AArch64 builds that would explain it (the `vmw_balloon` module depends on x86):
```
config VMWARE_BALLOON
        tristate "VMware Balloon Driver"
        depends on VMWARE_VMCI && X86 && HYPERVISOR_GUEST
        select MEMORY_BALLOON
        help
          This is VMware physical memory management driver which acts
          like a "balloon" that can be inflated to reclaim physical pages
          by reserving them in the guest and invalidating them in the
          monitor, freeing up the underlying machine pages so they can
          be allocated to other guests. The balloon can also be deflated
          to allow the guest to use more physical memory.

          If unsure, say N.

          To compile this driver as a module, choose M here: the
          module will be called vmw_balloon.
```

But I guess the questions still is what changed in Nixpkgs to cause this regression.

**Edit:** Seems like this does indeed only affect [nixos.iso_minimal.aarch64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.iso_minimal.aarch64-linux) (x86 is fine: [iso_minimal.x86_64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.iso_minimal.x86_64-linux)). The strange thing is that this error occured before but was ignored:

https://hydra.nixos.org/build/134729815 ([log](https://nix-cache.s3.amazonaws.com/log/09w1wqcclc75sfnfrj9xg68nrki26pyx-linux-5.4.88-modules-shrunk.drv)):
```
[...]
root module: virtio_balloon
  builtin dependency: virtio_balloon
root module: virtio_console
  builtin dependency: virtio_console
root module: mptspi
  dependency already copied: /nix/store/gwna9s2xs4x6l7hy9i9w8prbz0wl7763-linux-5.4.88-modules/lib/modules/5.4.88/kernel/drivers/scsi/scsi_transport_spi.ko.xz
  copying dependency: /nix/store/gwna9s2xs4x6l7hy9i9w8prbz0wl7763-linux-5.4.88-modules/lib/modules/5.4.88/kernel/drivers/message/fusion/mptbase.ko.xz
  copying dependency: /nix/store/gwna9s2xs4x6l7hy9i9w8prbz0wl7763-linux-5.4.88-modules/lib/modules/5.4.88/kernel/drivers/message/fusion/mptscsih.ko.xz
  copying dependency: /nix/store/gwna9s2xs4x6l7hy9i9w8prbz0wl7763-linux-5.4.88-modules/lib/modules/5.4.88/kernel/drivers/message/fusion/mptspi.ko.xz
root module: vmw_balloon
modprobe: FATAL: Module vmw_balloon not found in directory /nix/store/gwna9s2xs4x6l7hy9i9w8prbz0wl7763-linux-5.4.88-modules/lib/modules/5.4.88
  not found
root module: vmwgfx
modprobe: FATAL: Module vmwgfx not found in directory /nix/store/gwna9s2xs4x6l7hy9i9w8prbz0wl7763-linux-5.4.88-modules/lib/modules/5.4.88
  not found
root module: vmw_vmci
modprobe: FATAL: Module vmw_vmci not found in directory /nix/store/gwna9s2xs4x6l7hy9i9w8prbz0wl7763-linux-5.4.88-modules/lib/modules/5.4.88
  not found
root module: vmw_vsock_vmci_transport
modprobe: FATAL: Module vmw_vsock_vmci_transport not found in directory /nix/store/gwna9s2xs4x6l7hy9i9w8prbz0wl7763-linux-5.4.88-modules/lib/modules/5.4.88
  not found
root module: vmxnet3
  copying dependency: /nix/store/gwna9s2xs4x6l7hy9i9w8prbz0wl7763-linux-5.4.88-modules/lib/modules/5.4.88/kernel/drivers/net/vmxnet3/vmxnet3.ko.xz
[...]
```
