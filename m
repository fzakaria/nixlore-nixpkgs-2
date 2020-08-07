From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] joypixels: Switch from override to config option
Date: Fri, 07 Aug 2020 20:20:18 +0000
Message-ID: <94892.patch.25ca62c2a2d9@nixpkgs.nixlore.dev>
In-Reply-To: <94892@nixpkgs.nixlore.dev>
References: <94892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94892/commits/25ca62c2a2d9cadb0352882ef9cd8a1a1e79671e
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch from an overridden variable to an option specified in
configuration.nix or config.nix:
  ```
  joypixels.acceptLicense = true;
  ```
---
 pkgs/data/fonts/joypixels/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/fonts/joypixels/default.nix b/pkgs/data/fonts/joypixels/default.nix
index eb9bc5cf910d..2b39595f0e16 100644
--- a/pkgs/data/fonts/joypixels/default.nix
+++ b/pkgs/data/fonts/joypixels/default.nix
@@ -1,4 +1,6 @@
-{ stdenv, fetchurl, acceptLicense ? false }:
+{ stdenv, fetchurl, config
+, acceptLicense ? config.joypixels.acceptLicense or false
+}:
 
 let inherit (stdenv.hostPlatform) system;
 
@@ -40,8 +42,9 @@ assert !acceptLicense -> throw ''
     - ${joypixels-free-license.fullName} [1]
     - ${joypixels-license-appendix.fullName} [2]
 
-  You can express acceptance by overriding acceptLicense:
-    (joypixels.override { acceptLicense = true; })
+  You can express acceptance by setting acceptLicense to true in your
+  configuration (configuration.nix or config.nix):
+    joypixels.acceptLicense = true;
 
   [1]: ${joypixels-free-license.url}
   [2]: ${joypixels-license-appendix.url}
