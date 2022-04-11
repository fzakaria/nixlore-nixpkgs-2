From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware is really big
Date: Mon, 11 Apr 2022 15:41:25 +0000
Message-ID: <148197.c1095213898@nixpkgs.nixlore.dev>
In-Reply-To: <148197@nixpkgs.nixlore.dev>
References: <148197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148197#issuecomment-1095213898
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/archlinux/svntogit-packages/commit/4bf18f5a2d83ed8ddddaab708012ff6344cdea10
```patch
diff --git a/pkgs/os-specific/linux/firmware/linux-firmware/default.nix b/pkgs/os-specific/linux/firmware/linux-firmware/default.nix
index 22dc930d293..149c4d796bb 100644
--- a/pkgs/os-specific/linux/firmware/linux-firmware/default.nix
+++ b/pkgs/os-specific/linux/firmware/linux-firmware/default.nix
@@ -1,4 +1,4 @@
-{ stdenvNoCC, fetchgit, lib }:
+{ stdenvNoCC, fetchgit, lib, fetchpatch }:
 
 stdenvNoCC.mkDerivation rec {
   pname = "linux-firmware";
@@ -10,14 +10,22 @@ stdenvNoCC.mkDerivation rec {
     sha256 = "sha256-U5XZHzriZaPlgiAcrZnAA7K8PKnIGy58Pi6JziVFTR8=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://raw.githubusercontent.com/archlinux/svntogit-packages/4bf18f5a2d83ed8ddddaab708012ff6344cdea10/trunk/0001-Add-support-for-compressing-firmware-in-copy-firmware.patch";
+      sha256 = "sha256-2SSWoo28Tocyfp+vW/nuSsj2Uhqwgemw7vdBifFYlDU=";
+    })
+  ];
   installFlags = [ "DESTDIR=$(out)" ];
 
+  installTargets = [ "installcompress" ];
+
   # Firmware blobs do not need fixing and should not be modified
   dontFixup = true;
 
   outputHashMode = "recursive";
   outputHashAlgo = "sha256";
-  outputHash = "sha256-CAYJssH36aKhzvl0q60HyxgDXeAluspfnLLmawmWIQw=";
+  outputHash = "sha256-G8D8B7Wm3BTuia9DjXKkpmvxXdIhz0JYvZK+nxD7iT8=";
 
   meta = with lib; {
     description = "Binary firmware collection packaged by kernel.org";
```
```bash
$ thesize $(chase result1) # before
410M	/nix/store/l4iayn81ffjlpqah1jbhim21jmqi42f5-linux-firmware-20220310
410M	total
$ thesize $(chase result) # after
319M	/nix/store/wwdrcz4w6wxl02kq7df5fqzv68nrjcba-linux-firmware-20220310
319M	total
```
unless we  drop <5.3 kernels we'll have to wait until 2024 to compression https://www.kernel.org/category/releases.html
