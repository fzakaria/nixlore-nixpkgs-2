From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: A single bad generation prevents systemd-boot-builder.py from building later generations
Date: Thu, 23 Jul 2020 07:35:51 +0000
Message-ID: <93694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93694
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

If you have a "bad generation" for certain reason, it can break your ability to fix by switching to a new generation.

**To Reproduce**
Steps to reproduce the behavior:
1. Accidentally set as the system profile, and then run a `switch-to-configuration switch` on a system build that is meant for an aarch64.
2. Fix this.
3. Try to activate a proper new generation.

**Expected behavior**
It works. And `systemd-boot-builder.py` skips any generations that are bad.

**Additional context**
The problem basically came down to `initrd-append-secrets`  failing as bad of the 'bad generation' as `systemd-boot-builder.py` iterates over all system generations to build the boot entries.

I would suggest that maybe `systemd-boot-builder.py` should emit warnings but ultimately `continue` on failures such as failing to run `initrd-append-secrets`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93694
