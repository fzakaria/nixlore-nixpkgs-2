From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasma-sdk: 5.27.6 -> 5.27.6.1, drop workaround
Date: Wed, 21 Jun 2023 09:36:20 +0000
Message-ID: <238929.patch.46c7780b0ebd@nixpkgs.nixlore.dev>
In-Reply-To: <238929@nixpkgs.nixlore.dev>
References: <238929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238929/commits/46c7780b0ebd0f296bcb6594fc808e5a0faa2107
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8be18e91e1cd140b29faf423d40b3505dcb7cd88)
---
 pkgs/desktops/plasma-5/plasma-sdk.nix | 5 -----
 pkgs/desktops/plasma-5/srcs.nix       | 8 ++++----
 2 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/desktops/plasma-5/plasma-sdk.nix b/pkgs/desktops/plasma-5/plasma-sdk.nix
index 04f73c13ead7..88a1968d9d63 100644
--- a/pkgs/desktops/plasma-5/plasma-sdk.nix
+++ b/pkgs/desktops/plasma-5/plasma-sdk.nix
@@ -21,11 +21,6 @@
 mkDerivation {
   pname = "plasma-sdk";
 
-  # work around build failure due to duplicate docs
-  # see: https://invent.kde.org/plasma/plasma-sdk/-/issues/5
-  # FIXME: remove when fixed
-  postPatch = "rm -rf po/nl/docs/plasma-sdk";
-
   nativeBuildInputs = [ extra-cmake-modules kdoctools ];
   buildInputs = [
     karchive
diff --git a/pkgs/desktops/plasma-5/srcs.nix b/pkgs/desktops/plasma-5/srcs.nix
index b045efce9443..562a1282ac6b 100644
--- a/pkgs/desktops/plasma-5/srcs.nix
+++ b/pkgs/desktops/plasma-5/srcs.nix
@@ -364,11 +364,11 @@
     };
   };
   plasma-sdk = {
-    version = "5.27.6";
+    version = "5.27.6.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.6/plasma-sdk-5.27.6.tar.xz";
-      sha256 = "1gvniypjbd6a866vhs7npdf19004kmrb0b5g5mpkvpa7rzzfqlp3";
-      name = "plasma-sdk-5.27.6.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/plasma-sdk-5.27.6.1.tar.xz";
+      sha256 = "1byfknk60j4hajy1ibh25dv96irkpl4b5hyrrdg39m6fdx30wjrf";
+      name = "plasma-sdk-5.27.6.1.tar.xz";
     };
   };
   plasma-systemmonitor = {
