From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd initrd decryption prompt times out after 90 seconds
Date: Fri, 18 Aug 2023 18:19:17 +0000
Message-ID: <250003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250003
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

With systemd initrd and an encrypted rootfs, the system enters emergency mode if the decryption password is not entered within 90 seconds. This occurs because systemd device units time out by default after 90 seconds. Additionally, ZFS on LUKS (I haven't tested native ZFS encryption) times out after 60 seconds because of a [hardcoded timeout](https://github.com/NixOS/nixpkgs/blob/2f4e3f6fa553264d3b8bcf4d3561c0134b625afa/nixos/modules/tasks/filesystems/zfs.nix#L144) in `zfs-import-${pool}.service`.

To work around the first issue, I added [`x-systemd.device-timeout=0` to the root filesystem options](https://github.com/lopsided98/nixos-config/blob/83320b0cc963285220684dc786d29b3cff1ced19/machines/p-3400/default.nix#L9). To fix ZFS, I added the decrypted rootfs device unit as a dependency of `zfs-import-root.service`, so the 60 second timeout doesn't start until the device is decrypted. I also set `JobTimeoutSec=infinity` on the device unit (see [here](https://github.com/lopsided98/nixos-config/blob/83320b0cc963285220684dc786d29b3cff1ced19/machines/HP-Z420/default.nix#L122-L133)).

I don't see an obvious way to turn these workarounds into something that can be automatically configured in nixpkgs, but I think we should find some solution, because the current behavior is unexpected and annoying.

### Notify maintainers

@ElvishJerricco

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250003
