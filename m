From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable is blocked because of failing luks-format1 test
Date: Fri, 28 Aug 2020 13:09:05 +0000
Message-ID: <96479.c682546223@nixpkgs.nixlore.dev>
In-Reply-To: <96479@nixpkgs.nixlore.dev>
References: <96479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96479#issuecomment-682546223
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Increasing the kernel loglevel to 8 reveals the following log:

```log
boot-after-install: [    0.530834] Freeing unused kernel image memory: 1976K
boot-after-install: [    0.531483] Run /init as init process
boot-after-install: [    0.545577] stage-1-init: loading module virtio_balloon...
boot-after-install: [    0.550698] stage-1-init: loading module virtio_console...
boot-after-install: [    0.554044] stage-1-init: loading module virtio_rng...
boot-after-install: [    0.557359] stage-1-init: loading module dm_mod...
boot-after-install: [    0.563790] device-mapper: ioctl: 4.41.0-ioctl (2019-09-16) initialised: dm-devel@redhat.com
boot-after-install: [    0.565252] stage-1-init: running udev...
boot-after-install: [    0.570045] stage-1-init: Starting version 245
boot-after-install: performing optical character recognition
boot-after-install: sending monitor command: screendump /build/tmp1o6ne8yu
--
boot-after-install: [    0.910582] cdrom: Uniform CD-ROM driver Revision: 3.20
boot-after-install: [    0.912114] sr 1:0:0:0: Attached scsi CD-ROM sr0
boot-after-install: [    1.180542] stage-1-init: starting device mapper and LVM...
boot-after-install: [    1.347791] stage-1-init: hwclock: settimeofday: Invalid argument
boot-after-install: [    1.348704] clocksource: Switched to clocksource acpi_pm
boot-after-install: [    2.397577] SELinux: unrecognized netlink message: protocol=0 nlmsg_type=108 sclass=netlink_route_socket pid=108 comm=systemd-udevd
--
boot-after-install: [   20.326962] SELinux: unrecognized netlink message: protocol=0 nlmsg_type=108 sclass=netlink_route_socket pid=108 comm=systemd-udevd
boot-after-install: [   21.406098] SELinux: unrecognized netlink message: protocol=0 nlmsg_type=108 sclass=netlink_route_socket pid=108 comm=systemd-udevd
boot-after-install: [   22.424927] stage-1-init: waiting for device /dev/mapper/cryptroot to appear.......................
boot-after-install: [   22.426451] stage-1-init: Timed out waiting for device /dev/mapper/cryptroot, trying to mount anyway.
boot-after-install: [   22.445943] SELinux: unrecognized netlink message: protocol=0 nlmsg_type=108 sclass=netlink_route_socket pid=108 comm=systemd-udevd
boot-after-install: [   22.557292] stage-1-init: mounting /dev/mapper/cryptroot on /...
boot-after-install: [   22.607374] Kernel panic - not syncing: Attempted to kill init! exitcode=0x00000100
boot-after-install: [   22.608703] CPU: 0 PID: 1 Comm: init Not tainted 5.4.61 #1-NixOS
```

This shows that `stage-1-init` can't mount `/dev/mapper/cryptroot`, because the `dm_crypt` module is not loaded.

Comparing the the log section `Create the NixOS configuration` of the currently failing test run (https://hydra.nixos.org/build/126109626) with the last successful one (https://hydra.nixos.org/build/125651314) shows that the `hardware-configuration.nix` is missing the
```nix
boot.initrd.luks.devices."cryptroot".device = "...";
```

line.

So `nixos-install` failed to detect the encrypted device and this probably happened between 70cfd9d25e1d4f5a40f5d0a518f0749635792667 .. 8e6d8fe9f37a4565aa3c9bfe938003118c96e1f0
