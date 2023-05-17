From: "6t8k" <6t8k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/manual: rectify partitioning commands for UEFI/GPT
Date: Wed, 17 May 2023 20:12:19 +0000
Message-ID: <232491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232491
X-GitHub-Login: 6t8k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For GPT partition tables, there is no primary/logical/extended partition type, and the layout of `mkpart`'s options slightly differs depending on whether `parted` operates on an MBR or a GPT partition table.

This has so far resulted in the string "primary" being assigned to the GUID partition name field, which is probably unintended.

Rectify this by giving the GUID partitions sensible names and setting `fs-type` where applicable.

I'm not opinionated on the (proposed) partition names themselves - happy to use different ones instead, or uppercasing them (e.g. to match `ESP`).

###### Description of changes

###### Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/232491
base-commit: f31001c5b35d1c0a507efd3b75fafe39c37b6f67
