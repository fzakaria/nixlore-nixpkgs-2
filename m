From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu: libiscsi support
Date: Tue, 12 Jan 2021 08:06:35 +0000
Message-ID: <95274.c758482410@nixpkgs.nixlore.dev>
In-Reply-To: <95274@nixpkgs.nixlore.dev>
References: <95274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95274#issuecomment-758482410
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 95274` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

11 packages marked as broken and skipped:

- alpine-make-vm-image
- cloud-init
- cloud-utils
- multibootusb
- python37Packages.guestfs
- python38Packages.guestfs
- python39Packages.guestfs
- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light

  4 packages failed to build and are new build failures:

- cot: log https://termbin.com/dort <https://termbin.com/dort>
- (python38Packages.cot): log was empty
- python37Packages.cot: log https://termbin.com/59tw <https://termbin.com/59tw>
- python39Packages.cot: log https://termbin.com/2jf1 <https://termbin.com/2jf1>

6 packages built:

- libiscsi
- out-of-tree
- qemu
- qemu-utils
- qemu_kvm
- qemu_test
```diff
</details>
diff --git a/pkgs/development/python-modules/cot/default.nix b/pkgs/development/python-modules/cot/default.nix
index 89e26545d79..0c2bb961290 100644
--- a/pkgs/development/python-modules/cot/default.nix
+++ b/pkgs/development/python-modules/cot/default.nix
@@ -35,9 +35,10 @@ buildPythonPackage rec {
     "TestQCOW2"
     "TestRAW"
     "TestVMDKConversion"
+  ] ++ lib.optionals stdenv.isDarwin [
+    "test_serial_fixup_invalid_host"
   ];
 
-
   # argparse is part of the standardlib
   prePatch = ''
     substituteInPlace setup.py --replace "'argparse'," ""
```
