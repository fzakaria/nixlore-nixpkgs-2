From: "romulous75" <romulous75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sending a large amount of data over ssh results in "Input/output error"
Date: Wed, 20 Sep 2023 04:37:12 +0000
Message-ID: <256234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256234
X-GitHub-Login: romulous75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The following is a command that I've used many times on xubuntu without error.

`zfs send -c "somefs@snapshotName" | zstdmt -9 | pv | ssh root@servername "cat > /dir/target.file.zfs.zst"`

But on nixos-23.05 I get an "Input/output error" after above 32GBs of data (compressed). The target FS has 4TB free.

Possibly relates to https://github.com/NixOS/nix/issues/2794

**Steps To Reproduce**

Make a zfs snapshot and try to send it over ssh with the above command

**Expected behavior**

The command should exit 0

**`nix-env --version` output**

nix-env (Nix) 2.13.5

**Network Hardware**

Intel 540-T2 10Gbit nic (driver ixgbe)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256234
