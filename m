From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] netcdf: add bashNonInteractive for the nc-config shebang
Date: Sun, 13 Dec 2026 20:26:20 +0000
Message-ID: <602001.patch.5e912858d723@nixpkgs.nixlore.dev>
In-Reply-To: <602001@nixpkgs.nixlore.dev>
References: <602001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602001/commits/5e912858d7238ce99adbab4d184012eee9e38fc0
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netcdf/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ne/netcdf/package.nix b/pkgs/by-name/ne/netcdf/package.nix
index 34e5b3f47459..c7bd3519e3e5 100644
--- a/pkgs/by-name/ne/netcdf/package.nix
+++ b/pkgs/by-name/ne/netcdf/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bashNonInteractive,
   fetchurl,
   unzip,
   hdf5,
@@ -47,6 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebang of bin/nc-config
     curl
     hdf5
     libxml2
