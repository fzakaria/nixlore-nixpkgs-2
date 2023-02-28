From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] eccodes: build with gfortran 12 on darwin
Date: Tue, 28 Feb 2023 14:12:00 +0000
Message-ID: <218809.patch.bde026b382ad@nixpkgs.nixlore.dev>
In-Reply-To: <218809@nixpkgs.nixlore.dev>
References: <218809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218809/commits/bde026b382ad055731adf20dde7cde22a91a5eb6
X-GitHub-Login: Sebastiaan-Alvarez-Rodriguez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this makes the build pass
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5729ed1dc154..cacda4345552 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18729,6 +18729,7 @@ with pkgs;
   eccodes = callPackage ../development/libraries/eccodes {
     pythonPackages = python3Packages;
     stdenv = if stdenv.isDarwin then gccStdenv else stdenv;
+    gfortran = if stdenv.isDarwin then gfortran12 else gfortran;
   };
 
   eclib = callPackage ../development/libraries/eclib {};
