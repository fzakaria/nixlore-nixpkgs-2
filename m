From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2: 202302 -> 202305
Date: Thu, 06 Jul 2023 11:41:59 +0000
Message-ID: <241786.c1623535872@nixpkgs.nixlore.dev>
In-Reply-To: <241786@nixpkgs.nixlore.dev>
References: <241786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241786#issuecomment-1623535872
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe we should just take openssl from nixpkgs. something like this would probably work:
```diff
--- a/pkgs/development/compilers/edk2/default.nix
+++ b/pkgs/development/compilers/edk2/default.nix
@@ -8,6 +8,7 @@
 , llvmPackages_9
 , lib
 , buildPackages
+, openssl
 }:
 
 let
@@ -46,6 +47,12 @@ edk2 = buildStdenv.mkDerivation {
     })
   ];
 
+  prePatch = ''
+    rm -rf CryptoPkg/Library/OpensslLib/openssl
+    tar xf ${openssl.src} -C CryptoPkg/Library/OpensslLib
+    mv -v CryptoPkg/Library/OpensslLib/openssl-* CryptoPkg/Library/OpensslLib/openssl
+  '';
+
   # submodules
   src = fetchFromGitHub {
     owner = "tianocore";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a8687892e8c..f6c0befe390 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7270,7 +7270,9 @@ with pkgs;
 
   edit = callPackage ../applications/editors/edit { };
 
-  edk2 = callPackage ../development/compilers/edk2 { };
+  edk2 = callPackage ../development/compilers/edk2 {
+    openssl = openssl_1_1;
+  };
 
   edk2-uefi-shell = callPackage ../tools/misc/edk2-uefi-shell { };
```
