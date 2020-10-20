From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xserver fails to start with fonts.fontDir.enable = true;
Date: Tue, 20 Oct 2020 17:29:38 +0000
Message-ID: <101196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101196
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
X started using startx with `fonts.fontDir.enable = true;` doesn't find the fixed font.

**To Reproduce**
Steps to reproduce the behavior:
1. Set `fonts.fontDir.enable = true;`
2. Run startx in a tty

**Expected behavior**
X finding the font and starting.

**Actual behavior**
```
[    20.321] (EE) 
Fatal server error:
[    20.321] (EE) could not open default font 'fixed'(EE) 
[    20.321] (EE) 
Please consult the The X.Org Foundation support 
	 at http://wiki.x.org
 for help. 
[    20.321] (EE) Please also check the log file at "/home/r/.xorg.log" for additional information.
[    20.321] (EE) 
[    20.321] (II) AIGLX: Suspending AIGLX clients for VT switch
[    20.339] (EE) Server terminated with error (1). Closing log file.
```
**Additional context**
This only happens if `fonts.fonts` does not include `xorg.fontmiscmisc`, i.e. with `fonts.enableDefaultFonts = false;`

**Notify maintainers**

Introduced in https://github.com/NixOS/nixpkgs/commit/eda7e23ea4c276e593bb399e552a5701a6e725f1 cc @rnhmjoj @hir12111

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.1, NixOS, 21.03pre248135.cabb90e2123 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-21.03pre248135.cabb90e2123, nixos-2003-20.03.3129.d3784204ba1, nixos-unstable-21.03pre247760.8133b9cb5f7"`
 - channels(r): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101196
