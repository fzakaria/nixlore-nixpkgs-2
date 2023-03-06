From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-generate-config should not create fileSystems entries for non-legacy ZFS mounts, unless needed by initrd
Date: Mon, 06 Mar 2023 00:49:04 +0000
Message-ID: <219772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219772
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
ZFS will mount stage 2 file systems itself if they have a non-legacy mountpoint. If the `mountpoint` property is out of sync with a mountpoint in `/etc/fstab`, systemd will fail to mount the dataset, consider the out-of-sync mount unit failed, and the boot will enter emergency mode.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/219772
