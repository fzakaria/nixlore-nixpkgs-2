From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/systems/platforms: treat missing cpu version as generic pcBase
Date: Wed, 30 Dec 2020 23:34:06 +0000
Message-ID: <107999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107999
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Since 40e7be1 all ARM platforms that didn't have a parsed cpu version
(e.g. arm-none-eabi) would be handled as armv7l-hf-multiplatform which
did break building arm-trusted-platform packages for some targets (e.g.
rk3399).

Using pcBase as fallback, instead of armv7l-hf-multiplatform,
corresponds with the behaviour we had before 40e7be1.




###### Things done


- [X] building `ubootRockPi4` on aarch64-linux works again

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107999
base-commit: ff97a25fc6da512edf8fb32cf27f001e0d7382c0
