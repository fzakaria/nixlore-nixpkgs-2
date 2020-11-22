From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grub: Explain how `device`/`devices`/"nodev" interact with `mirroredBoots` and which to use when
Date: Sun, 22 Nov 2020 23:03:35 +0000
Message-ID: <104641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104641
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to do the same as https://elis.nu/blog/2019/08/encrypted-zfs-mirror-with-mirrored-boot-on-nixos/ but with GPT (because of disks > 2TB) on a BIOS-only machine.

As written there I set

```
boot.loader.grub.device = "nodev";
```

but that caused my `boot.loader.grub.mirroredBoots.*.devices` to be ignored completely.

The current docs for `mirroredBoots` and `boot.loader.grub.device` seem to carefully avoid talking about each other. I think we should change that and explicitly say which to use when and how.

---

My workaround: Do not declare `boot.loader.grub.device` at all, instead use only `mirroredBoots`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104641
