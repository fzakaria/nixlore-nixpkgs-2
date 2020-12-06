From: "bmartynov" <bmartynov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild switch failed due to xml validation error in release notes and manual
Date: Sun, 06 Dec 2020 12:10:13 +0000
Message-ID: <106057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106057
X-GitHub-Login: bmartynov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
manual-combined.xml:3: element info: Relax-NG validity error : Element book has extra content: info
     1  <?xml version="1.0"?>
     2  <book xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink" xmlns:xi="http://www.w3.org/2001/XInclude" version="5.0" xml:id="book-nixos-manual">
     3   <info>
     4    <title>NixOS Manual</title>
     5    <subtitle>Version 21.03
     6    </subtitle>
     7   </info>

manual-combined.xml fails to validate
```
### Steps to reproduce

nix-channel --update
nixos-rebuild switch

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.17, NixOS, 21.03pre250093.0da76dab4c2 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 3.0pre20201020_e0ca98c`
 - channels(root): `"nixpkgs-21.03pre256644.b3193b24e44"`
 - channels(boris): `"home-manager, nixpkgs-21.03pre256488.b3abbd61f52, nixpkgs_main, nixos-20.03-20.03.2802.f8a10a77193"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106057
