From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libvirt: unable to use Cloud Hypervisor
Date: Fri, 08 Apr 2022 10:51:24 +0000
Message-ID: <167850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167850
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking the build logs of libvirt, it seems Cloud Hypervisor support is enabled:

```
libvirt 8.1.0

  Drivers
    QEMU                : YES
    OpenVZ              : YES
    VMware              : YES
    VBox                : YES
    libxl               : NO
    LXC                 : YES
    Cloud-Hypervisor    : YES
    ESX                 : YES
    Hyper-V             : NO
    vz                  : NO
    Bhyve               : NO
    Test                : YES
    Remote              : YES
    Network             : YES
    Libvirtd            : YES
    Interface           : YES
```

The outputs contain the necessary systemd unit files (`virtchd{,-admin,-ro}.socket`, `virtchd.service`).

The three socket files all are supposed to activate `virtchd.service`. However, that one doesn't seem to start up correctly, as it says "Initialization of mandatory cloud-hypervisor state driver skipped".

```
× virtchd.service - Virtualization Cloud-Hypervisor daemon
     Loaded: loaded (/etc/systemd/system/virtchd.service; linked; vendor preset: enabled)
    Drop-In: /run/systemd/system/virtchd.service.d
             └─override.conf
     Active: failed (Result: start-limit-hit) since Fri 2022-04-08 10:43:21 UTC; 6min ago
TriggeredBy: × virtchd.socket
             × virtchd-admin.socket
             × virtchd-ro.socket
       Docs: man:virtchd(8)
             https://libvirt.org
    Process: 3484224 ExecStart=/nix/store/556nkxhk15r8fm1m4gfw6mb4qq6a59nn-libvirt-8.1.0/sbin/virtchd $VIRTCHD_ARGS (code=exited, status=0/SUCCESS)
   Main PID: 3484224 (code=exited, status=0/SUCCESS)
         IP: 0B in, 0B out
        CPU: 21ms

Apr 08 10:43:21 box systemd[1]: Starting Virtualization Cloud-Hypervisor daemon...
Apr 08 10:43:21 box systemd[1]: Started Virtualization Cloud-Hypervisor daemon.
Apr 08 10:43:21 box virtchd[3484224]: libvirt version: 8.1.0
Apr 08 10:43:21 box virtchd[3484224]: hostname: box
Apr 08 10:43:21 box virtchd[3484224]: Initialization of mandatory cloud-hypervisor state driver skipped
Apr 08 10:43:21 box virtchd[3484224]: Driver state initialization failed
Apr 08 10:43:21 box systemd[1]: virtchd.service: Deactivated successfully.
Apr 08 10:43:21 box systemd[1]: virtchd.service: Start request repeated too quickly.
Apr 08 10:43:21 box systemd[1]: virtchd.service: Failed with result 'start-limit-hit'.
Apr 08 10:43:21 box systemd[1]: Failed to start Virtualization Cloud-Hypervisor daemon.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167850
