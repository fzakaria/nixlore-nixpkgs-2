From: "crinklywrappr" <crinklywrappr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fbterm freezes when scrolling in vim
Date: Mon, 06 Jul 2020 23:34:07 +0000
Message-ID: <92529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92529
X-GitHub-Login: crinklywrappr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
If I open a file [in vim] larger than the framebuffer height, press `G` and start scrolling up, fbterm freezes.  I am not able to switch VTs and have to forcibly shutdown.  I assume that fbterm is the culprit since it is essentially abandonware with lots of issues, and vim works fine in the VT and everywhere else I've used it.

**To Reproduce**
Steps to reproduce the behavior:
1. vim large-file
2. G
3. scroll up

**Expected behavior**
Scrolling should not cause a freeze or crash.

**Additional context**
This could be due to some oddity on my personal setup.  I am running Artix with s6, which starts a userspace vt where fbterm is being executed.  I am using the Spleen bitmap font, also in nix, since TTF and OTF no longer render properly in fbterm for some time. Last, I am running in virtualbox *without* guest additions, which likely means no kms.

**Notify maintainers**
@OmnipotentEntity @Mic92 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.6-artix1-1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixpkgs-20.09pre232692.7db146538e4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/92529
