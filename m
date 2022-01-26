From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZFS boot support is broken for Virtio drives with unassigned serial numbers
Date: Wed, 26 Jan 2022 19:50:55 +0000
Message-ID: <156897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156897
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Virtio drives w/o serial numbers aren't visible in `/dev/disk/by-id` but ZFS boot logic attempts to import zpools from `/dev/disk/by-id` only.

Possibly other paths (e.g.  `/dev/disk/by-path`) should be tried too.

An easy way to reproduce that would be to create a libvirt machine with one Virtio drive and unassigned serial number, install NixOS with ZFS support and try to boot.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156897
