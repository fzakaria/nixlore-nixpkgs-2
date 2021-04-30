From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: mark compatible with 5.12 kernel
Date: Fri, 30 Apr 2021 12:40:13 +0000
Message-ID: <121113.c830066610@nixpkgs.nixlore.dev>
In-Reply-To: <121113@nixpkgs.nixlore.dev>
References: <121113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121113#issuecomment-830066610
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe adding an additional assertion to the derivation like in the [exfat](https://github.com/NixOS/nixpkgs/blob/217ee74d643f871c7e808891d5abf4018ca6482f/pkgs/os-specific/linux/exfat/default.nix#L8-L11) module would help.

Patch (untested since I cannot reproduce locally)
```patch
diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
index adfd0cda819..6a789a6d94a 100644
--- a/pkgs/os-specific/linux/zfs/default.nix
+++ b/pkgs/os-specific/linux/zfs/default.nix
@@ -30,6 +30,15 @@ let
     , isUnstable ? false
     , kernelCompatible ? null }:
 
+    let
+      isBroken = if
+        buildKernel && (kernelCompatible != null) && !kernelCompatible
+        then builtins.trace ''
+          Linux v${kernel.version} is not yet supported by zfsonlinux v${version}.
+          ${lib.optionalString (!isUnstable) "Try zfsUnstable or set the NixOS option boot.zfs.enableUnstable."}
+        '' true
+        else false;
+    in
     stdenv.mkDerivation {
       name = "zfs-${configFile}-${version}${optionalString buildKernel "-${kernel.version}"}";
 
@@ -171,6 +180,8 @@ let
           ];
       };
 
+      assertion = assert (!isBroken); null;
+
       meta = {
         description = "ZFS Filesystem Linux Kernel module";
         longDescription = ''
@@ -182,13 +193,7 @@ let
         license = licenses.cddl;
         platforms = platforms.linux;
         maintainers = with maintainers; [ hmenke jcumming jonringer wizeman fpletz globin mic92 ];
-        broken = if
-          buildKernel && (kernelCompatible != null) && !kernelCompatible
-          then builtins.trace ''
-            Linux v${kernel.version} is not yet supported by zfsonlinux v${version}.
-            ${lib.optionalString (!isUnstable) "Try zfsUnstable or set the NixOS option boot.zfs.enableUnstable."}
-          '' true
-          else false;
+        broken = isBroken;
       };
     };
 in {
```
