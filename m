From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Systemd Stage 1 includes unnecessary fsPackages
Date: Wed, 16 Nov 2022 16:47:45 +0000
Message-ID: <201519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201519
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned in #201396, if you have `boot.initrd.systemd.enable = true;`, then initrd will contain the `bin` directories of *all* `system.fsPackages`, which is undesirable. For instance, this by default includes `dosfstools` in initrd, which is obviously not necessary for almost anyone.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201519
