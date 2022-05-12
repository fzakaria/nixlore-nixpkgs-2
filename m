From: "luizribeiro" <luizribeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: samba installed and zed running by default (even without using zfs)
Date: Thu, 12 May 2022 00:10:17 +0000
Message-ID: <172637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172637
X-GitHub-Login: luizribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The other day as I was building one of my aarch64 hosts I noticed that the build was taking a long time because of `samba`. I was a bit confused by that because I wasn’t using samba on that host at all. Looking up the dependency tree, it looks like `samba` is being pulled because of `zfs-user`.

Looking a bit further, I also noticed that zed is running even though I’m not using zfs on this host (which we may or may not be okay with?).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build a minimal NixOS install.

### Expected behavior
I didn’t expect samba to be installed by default in a minimal NixOS install.

### Additional context
I see we decided to include zfs support by default here: 6db866cbd2e90525163074788dabbb3d7374e0ba

I believe zfs might be pulling in samba because of this patch:

https://github.com/NixOS/nixpkgs/blob/64aaa351a5ec51a361a6b78f31f2ebb8778f0e7f/pkgs/os-specific/linux/zfs/default.nix#L71

If we agree that this isn’t ideal behavior, we might want to:

1. Make zfs not depend on samba.
2. Only enable zfs if any of the declared filesystems actually uses it.
### Notify maintainers
@grahamc since you may have thoughts on this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172637
