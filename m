From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pdfstudio: gcc -> stdenv.cc.cc
Date: Wed, 18 Jan 2023 05:33:46 +0000
Message-ID: <211334.patch.210852bd518f@nixpkgs.nixlore.dev>
In-Reply-To: <211334@nixpkgs.nixlore.dev>
References: <211334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211334/commits/210852bd518f8a79d78b26419c5e4e169dd13fbe
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/pdfstudio/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/pdfstudio/default.nix b/pkgs/applications/misc/pdfstudio/default.nix
index 88af09a83ab2..6162207693be 100644
--- a/pkgs/applications/misc/pdfstudio/default.nix
+++ b/pkgs/applications/misc/pdfstudio/default.nix
@@ -9,10 +9,10 @@
 # - pname is either "pdfstudio${year}" or "pdfstudioviewer".
 
 { lib
+, stdenv
 , program ? "pdfstudio"
 , year ? "2022"
 , fetchurl
-, gcc
 , callPackage
 , jdk11
 , jdk17
@@ -50,7 +50,7 @@ in
       sha256 = "sha256-wQgVWz2kS+XkrqvCAUishizfDrCwGyVDAAU4Yzj4uYU=";
     };
     extraBuildInputs = [
-      (lib.getLib gcc)  # for libstdc++.so.6 and libgomp.so.1
+      (lib.getLib stdenv.cc.cc)  # for libstdc++.so.6 and libgomp.so.1
     ];
     jdk = jdk11;
   };
@@ -63,7 +63,7 @@ in
       sha256 = "sha256-B3RrftuKsPWUWP9hwnq4i311hgZgwZLqG1pJLdilfQI=";
     };
     extraBuildInputs = [
-      (lib.getLib gcc)  # for libstdc++.so.6 and libgomp.so.1
+      (lib.getLib stdenv.cc.cc)  # for libstdc++.so.6 and libgomp.so.1
     ];
     jdk = jdk17;
   };
