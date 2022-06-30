From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Raspberry Pi 4: No HDMI console output after upgrade from 21.11 ceaca998029
Date: Thu, 30 Jun 2022 11:52:33 +0000
Message-ID: <179701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179701
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

If I do a `nixos-rebuild switch && reboot` or boot from the latest `nixos-sd-image-22.05.1241.5ec2af9f483-aarch64-linux.img.zst`, I no longer get a login prompt/shell and the monitor goes into power saving mode.

### Steps To Reproduce
Steps to reproduce the behavior:
1. On a RPI4 with keyboard and monitor , boot with `nixos-sd-image-21.11.335677.ceaca998029-aarch64-linux.img.zst`
2. `nixos-generate-config && nixos-rebuild switch  && reboot` (System comes back up fine)
3.  `nix-channel --update && nixos-rebuild switch` (Note that console font size changes but otherwise things seem ok)
4. `reboot`
5. Watch the bootloader and kernel output scroll by, then the screen goes black, and instead of a login prompt, it says `No Signal`

### Expected behavior
I expect to see a login prompt after boot, or at least console output showing an error. When booting from the latest installer I expect to see a `bash` shell prompt.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
This is a minimal config with no xserver enabled. If I enable openssh, it seemed to take a really long time before accepting connections, but eventually it did and I was able to get these errors from `dmesg`
```console
[   14.500222] bcmgenet fd580000.ethernet eth0: Link is Up - 1Gbps/Full - flow control rx/tx
[   14.500248] IPv6: ADDRCONF(NETDEV_CHANGE): eth0: link becomes ready
[   21.220149] [drm:drm_atomic_helper_wait_for_flip_done [drm_kms_helper]] *ERROR* [CRTC:64:crtc-3] flip_done timed out
[   21.220967] Console: switching to colour frame buffer device 480x135
[   31.460142] [drm:drm_atomic_helper_wait_for_dependencies [drm_kms_helper]] *ERROR* [CRTC:64:crtc-3] flip_done timed out
[   41.700144] [drm:drm_atomic_helper_wait_for_dependencies [drm_kms_helper]] *ERROR* [CONNECTOR:32:HDMI-A-1] flip_done timed out
[   51.940146] [drm:drm_atomic_helper_wait_for_dependencies [drm_kms_helper]] *ERROR* [PLANE:60:plane-3] flip_done timed out
[   62.180145] [drm:drm_atomic_helper_wait_for_flip_done [drm_kms_helper]] *ERROR* [CRTC:64:crtc-3] flip_done timed out
[   62.256774] vc4-drm gpu: [drm] fb0: vc4drmfb frame buffer device
[   72.676153] [drm:drm_atomic_helper_wait_for_dependencies [drm_kms_helper]] *ERROR* [CRTC:64:crtc-3] flip_done timed out
[   82.916122] [drm:drm_atomic_helper_wait_for_dependencies [drm_kms_helper]] *ERROR* [CONNECTOR:32:HDMI-A-1] flip_done timed out
[   93.154805] [drm:drm_atomic_helper_wait_for_dependencies [drm_kms_helper]] *ERROR* [PLANE:60:plane-3] flip_done timed out
[  103.394097] [drm:drm_atomic_helper_wait_for_flip_done [drm_kms_helper]] *ERROR* [CRTC:64:crtc-3] flip_done timed out
[  113.633731] [drm:drm_atomic_helper_wait_for_dependencies [drm_kms_helper]] *ERROR* [CRTC:64:crtc-3] flip_done timed out
[  123.873547] [drm:drm_atomic_helper_wait_for_dependencies [drm_kms_helper]] *ERROR* [CONNECTOR:32:HDMI-A-1] flip_done timed out
[  134.113426] [drm:drm_atomic_helper_wait_for_dependencies [drm_kms_helper]] *ERROR* [PLANE:60:plane-3] flip_done timed out
[  144.353376] [drm:drm_atomic_helper_wait_for_flip_done [drm_kms_helper]] *ERROR* [CRTC:64:crtc-3] flip_done timed out
[  154.592836] [drm:drm_atomic_helper_wait_for_dependencies [drm_kms_helper]] *ERROR* [CRTC:64:crtc-3] flip_done timed out
[  164.832220] [drm:drm_atomic_helper_wait_for_dependencies [drm_kms_helper]] *ERROR* [CONNECTOR:32:HDMI-A-1] flip_done timed out
[  175.071729] [drm:drm_atomic_helper_wait_for_dependencies [drm_kms_helper]] *ERROR* [PLANE:60:plane-3] flip_done timed out
[  185.311353] [drm:drm_atomic_helper_wait_for_flip_done [drm_kms_helper]] *ERROR* [CRTC:64:crtc-3] flip_done timed out
[  195.807049] [drm:drm_atomic_helper_wait_for_dependencies [drm_kms_helper]] *ERROR* [CRTC:64:crtc-3] flip_done timed out
[  206.046825] [drm:drm_atomic_helper_wait_for_dependencies [drm_kms_helper]] *ERROR* [CONNECTOR:32:HDMI-A-1] flip_done timed out
[  216.286609] [drm:drm_atomic_helper_wait_for_dependencies [drm_kms_helper]] *ERROR* [PLANE:60:plane-3] flip_done timed out
[  226.526417] [drm:drm_atomic_helper_wait_for_flip_done [drm_kms_helper]] *ERROR* [CRTC:64:crtc-3] flip_done timed out
```
`nvd diff` shows these changes between `ceaca998029` and `891016b5cf1` (sorry this was after including my standard configuration [on both sides], so includes some irrelevant packages):
```console
[nix-shell:~]# nvd diff /nix/var/nix/profiles/system-{3,4}-link
<<< /nix/var/nix/profiles/system-3-link
>>> /nix/var/nix/profiles/system-4-link
Version changes:
[U*]  #01  bind                9.16.16-host, 9.16.16-lib, 9.16.16-man -> 9.16.27-host, 9.16.27-lib, 9.16.27-man
[U*]  #02  cpupower            5.10.94 -> 5.10.122
[U.]  #03  cyrus-sasl          2.1.27 -> 2.1.28
[U.]  #04  expat               2.4.3 -> 2.4.7
[U.]  #05  getent-glibc        2.33-78 -> 2.33-123
[U*]  #06  git                 2.33.1, 2.33.1-doc -> 2.33.3, 2.33.3-doc
[U*]  #07  glibc               2.33-78, 2.33-78-bin, 2.33-78-dev -> 2.33-123, 2.33-123-bin, 2.33-123-dev
[U*]  #08  glibc-locales       2.33-78 -> 2.33-123
[U*]  #09  gzip                1.11, 1.11-info, 1.11-man -> 1.12, 1.12-info, 1.12-man
[U.]  #10  initrd-linux        5.10.94 -> 5.10.122
[U*]  #11  libressl            3.4.1, 3.4.1-man, 3.4.1-nc -> 3.4.3, 3.4.3-man, 3.4.3-nc
[U.]  #12  linux               5.10.94, 5.10.94-dev, 5.10.94-modules-shrunk -> 5.10.122, 5.10.122-dev, 5.10.122-modules-shrunk
[U.]  #13  mount-util-linux    2.37.3 -> 2.37.4
[U.]  #14  netdata             1.32.1 -> 1.33.1
[U.]  #15  nixos-system-nixos  21.11.335677.ceaca998029 -> 21.11.337909.891016b5cf1
[U.]  #16  nss                 3.73 -> 3.76.1
[U.]  #17  nss-cacert          3.74, 3.74-p11kit -> 3.77, 3.77-p11kit
[U*]  #18  openssl             1.1.1m x2, 1.1.1m-bin, 1.1.1m-dev, 1.1.1m-doc, 1.1.1m-man -> 1.1.1o x2, 1.1.1o-bin, 1.1.1o-dev, 1.1.1o-doc, 1.1.1o-man
[U.]  #19  python3             3.9.6, 3.9.6-env -> 3.9.13, 3.9.13-env
[U.]  #20  python3-minimal     3.9.6 -> 3.9.13
[U*]  #21  strace              5.16 -> 5.17
[U*]  #22  tailscale           1.20.1 -> 1.22.2
[U.]  #23  tzdata              2021c -> 2022a
[U*]  #24  util-linux          2.37.3, 2.37.3-bin x2, 2.37.3-dev, 2.37.3-lib x2, 2.37.3-man -> 2.37.4, 2.37.4-bin x2, 2.37.4-dev, 2.37.4-lib x2, 2.37.4-man
[U*]  #25  vim                 8.2.4186 -> 8.2.4975
[U*]  #26  wget                1.21.2 -> 1.21.3
[U.]  #27  zlib                1.2.11, 1.2.11-dev -> 1.2.12, 1.2.12-dev
[U*]  #28  zstd                1.5.0, 1.5.0-bin, 1.5.0-dev, 1.5.0-man -> 1.5.2, 1.5.2-bin, 1.5.2-dev, 1.5.2-man
Added packages:
[A.]  #1  initrd-kmod-blacklist-ubuntu  <none>
[A.]  #2  mdadm.conf                    <none>
[A.]  #3  protobuf                      3.19.0
Closure size: 716 -> 719 (707 paths added, 704 paths removed, delta +3).

[nix-shell:~]# 
```
### Notify maintainers

Not sure. @blitz @samueldr maybe know something?

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[root@nixos:~]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 5.10.122, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.337909.891016b5cf1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179701
