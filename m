From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2-uefi-shell: fix build when sandboxing is disabled on x86_64-darwin
Date: Tue, 10 Dec 2024 20:51:47 +0000
Message-ID: <201095.c2532865203@nixpkgs.nixlore.dev>
In-Reply-To: <201095@nixpkgs.nixlore.dev>
References: <201095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201095#issuecomment-2532865203
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to break cross. Should be

```diff
diff --git a/pkgs/by-name/ed/edk2-uefi-shell/package.nix b/pkgs/by-name/ed/edk2-uefi-shell/package.nix
index 723833ab45cf..eb5b4cd06ea7 100644
--- a/pkgs/by-name/ed/edk2-uefi-shell/package.nix
+++ b/pkgs/by-name/ed/edk2-uefi-shell/package.nix
@@ -5,6 +5,7 @@
 , util-linux
 , nasm
 , python3
+, pkgsBuildHost
 }:
 edk2.mkDerivation "ShellPkg/ShellPkg.dsc" (finalAttrs: {
   pname = "edk2-uefi-shell";
@@ -18,7 +19,7 @@ edk2.mkDerivation "ShellPkg/ShellPkg.dsc" (finalAttrs: {
 
   # Set explicitly to use Python 3 from nixpkgs. Otherwise, the build system will detect and try to
   # use `/usr/bin/python3` on Darwin when sandboxing is disabled.
-  PYTHON_COMMAND = "${lib.getBin python3}/bin/python3";
+  PYTHON_COMMAND = "${lib.getBin pkgsBuildHost.python3}/bin/python3";
 
   # We only have a .efi file in $out which shouldn't be patched or stripped
   dontPatchELF = true;
```

IMO
