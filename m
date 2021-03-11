From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: initrd.luks.devices.<dev>.fallbackToPassword IS NOT USED if the wrong keyfile is provided
Date: Thu, 11 Mar 2021 19:52:02 +0000
Message-ID: <115982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115982
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The password fallback for LUKS devices is only used if the keyfile is missing.

The machine is a dual-persona machine that sometimes boots under Hyper-V. When it boots there, it gets an extra hard drive that is the LUKS keyfile. But now, I'm physically booting it and some other random device is showing up at `/dev/sdb`.

One fix would be for me to have done this properly in the first place and used a `/dev/disk/by-id` sort of reference.

But I also feel like we should try to handle this case. (Or maybe not, and just pour our efforts into using more systemd-cryptsetup goodness).

**To Reproduce**
Steps to reproduce the behavior:
1. Use a keyfile with LUKS
2. Enable fallback
3. Have an invalid keyfile available

**Expected behavior**

Hope for it to fail with the keyfile and fallback to password.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115982
