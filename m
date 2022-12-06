From: "damianoognissanti" <97738787+damianoognissanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcamera: 0.0.1 -> 0.0.2
Date: Tue, 06 Dec 2022 08:57:32 +0000
Message-ID: <204753.patch.fd6349277b3f@nixpkgs.nixlore.dev>
In-Reply-To: <204753@nixpkgs.nixlore.dev>
References: <204753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204753/commits/fd6349277b3f9009a591392860c89d3a165aa1d8
X-GitHub-Login: damianoognissanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libcamera 0.0.2 has been released
https://git.libcamera.org/libcamera/libcamera.git/commit/?id=2b1e1cd1ab12ae951fdb320968972c5c5f783e70
---
 pkgs/development/libraries/libcamera/default.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libcamera/default.nix b/pkgs/development/libraries/libcamera/default.nix
index ff7cd7a193e3..87ab31d6666f 100644
--- a/pkgs/development/libraries/libcamera/default.nix
+++ b/pkgs/development/libraries/libcamera/default.nix
@@ -1,5 +1,6 @@
 { stdenv
 , fetchgit
+, fetchpatch
 , lib
 , meson
 , ninja
@@ -21,14 +22,22 @@
 
 stdenv.mkDerivation rec {
   pname = "libcamera";
-  version = "0.0.1";
+  version = "0.0.2";
 
   src = fetchgit {
     url = "https://git.libcamera.org/libcamera/libcamera.git";
     rev = "v${version}";
-    hash = "sha256-u5FnfXBCjwSp8QBrH8KIkVGV32/9pff41ZWjWXOwuMI=";
+    hash = "sha256-IpZHiDGkXbVvzo3K1mADWKk2jXwXW7t8rFNt3qZZa9A=";
   };
 
+  patches = [
+    # fix crash of the entire audio system with some faulty cameras
+    (fetchpatch {
+      url = "https://git.libcamera.org/libcamera/libcamera.git/patch/?id=96ed45b9711e5c70afc4f91eab0ed657ccfb9695";
+      sha256 = "sha256-u6THljVnOHB2Az8Icq4sgs5LN0WkO1g6F0r7OQFeFjE=";
+    })
+  ];
+
   postPatch = ''
     patchShebangs utils/
   '';
