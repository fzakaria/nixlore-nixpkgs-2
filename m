From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-repart waits for sysroot.mount in initrd
Date: Tue, 02 May 2023 22:17:23 +0000
Message-ID: <229555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229555
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `boot.initrd.systemd.repart` option is of extremely limited utility because it currently expects the root FS to already be formatted, meaning almost anything you could do with it in initrd could instead be done in stage 2. The only use case that's been described so far is resizing the root FS to make room for activation to do its modifications to it.

Instead, it should not depend on `sysroot.mount`, so that it can be used to create, resize, and/or format the root FS. This creates challenges though, as `systemd-repart` is designed to operate with at least one of `/sysusr/usr` or `/sysroot` mounted, and we don't really have a `/usr` equivalent except *maybe* `/nix/store`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/229555
