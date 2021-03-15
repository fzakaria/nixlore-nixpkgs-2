From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fix usbip listing functionality
Date: Mon, 15 Mar 2021 04:29:33 +0000
Message-ID: <116380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116380
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `configureFlags = [ "--with-usbids-dir=${hwdata}/share/hwdata/" ];` to
https://github.com/NixOS/nixpkgs/blob/3e6571316c65638e7a4c1aa2f2700e405be82487/pkgs/os-specific/linux/usbip/default.nix based on
https://github.com/NixOS/nixpkgs-channels/blob/4762fba469e2baa82f983b262e2c06ac2fdaae67/pkgs/tools/admin/lxd/default.nix#L32 and 
https://github.com/torvalds/linux/blob/fcadab740480e0e0e9fa9bd272acd409884d431a/tools/usb/usbip/configure.ac#L90

before: 
```
$ usbip list -l
usbip: error: failed to open /usr/share/hwdata//usb.ids
 - busid 1-1 (0483:3748)
   unknown vendor : unknown product (0483:3748)
```

after: 
```
$ usbip --debug list -l
 - busid 1-1 (0483:3748)
   STMicroelectronics : ST-LINK/V2 (0483:3748)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116380
