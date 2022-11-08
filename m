From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos,doc: use networkmanager and nmtui on the non-graphical installer for better UX
Date: Tue, 08 Nov 2022 04:44:03 +0000
Message-ID: <199777.c1306627412@nixpkgs.nixlore.dev>
In-Reply-To: <199777@nixpkgs.nixlore.dev>
References: <199777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199777#issuecomment-1306627412
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### On this branch:
```
nixpkgs on  mod-doc-ifwifi-installer [$]
❯ dust ./result/iso
4.1G   ┌── nixos-minimal-22.11pre130979.gfedcba-aarch64-linux.iso

# in bytes
❯ l -B /nix/store/gxc939amrx95d3gahdfwv04k4r9qgkaq-nixos-minimal-22.11pre130979.gfedcba-x86_64-linux.iso/iso/nixos-minimal-22.11pre130979.gfedcba-x86_64-linux.iso
Permissions          Size User      Date Modified Name
.r--r--r--  4,408,750,080 blaggacao 31 Dec  1969  /nix/store/gxc939amrx95d3gahdfwv04k4r9qgkaq-nixos-minimal-22.11pre130979.gfedcba-x86_64-linux.iso/iso/nixos-minimal-22.11pre130979.gfedcba-x86_64-linux.iso
```
### The Commit Reverted:
```
nixpkgs on  mod-doc-ifwifi-installer [$⇡] took 4s
❯ g log HEAD
commit 7ba81600d1ffdf27ba9d22dc0d43b716a7eafe28 (HEAD -> mod-doc-ifwifi-installer)
Author: David Arnold <david.arnold@iohk.io>
Date:   Mon Nov 7 22:09:17 2022 -0500

    Revert "nixos,doc: use networkmanager and nmtui to improve installation device UX"

    This reverts commit 379fb7b346b2113d1efdcf6fe3e68d4ab34a704b.
```
->
```
❯ dust ./result/iso
3.9G   ┌── nixos-minimal-22.11pre130979.gfedcba-aarch64-linux.iso

❯ l -B ./result/iso
Permissions          Size User      Date Modified Name
.r--r--r--  4,201,213,952 blaggacao 31 Dec  1969  nixos-minimal-22.11pre130979.gfedcba-aarch64-linux.iso
```
Hence, roughly 200Mb for `nm`.
