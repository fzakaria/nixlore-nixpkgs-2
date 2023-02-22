From: "Jeremy Kolb" <kjeremy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wireshark: Fix Wireshark_PLUGIN_INSTALL_DIR
Date: Wed, 22 Feb 2023 23:36:57 +0000
Message-ID: <217770.patch.2d555918cbd5@nixpkgs.nixlore.dev>
In-Reply-To: <217770@nixpkgs.nixlore.dev>
References: <217770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217770/commits/2d555918cbd5a8d069f3d33c4b3415292f1df960
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows external plugins to be compiled against Wireshark.

Fixes #216698
---
 pkgs/applications/networking/sniffers/wireshark/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/sniffers/wireshark/default.nix b/pkgs/applications/networking/sniffers/wireshark/default.nix
index 1dabe93728c0..26c32598ce2c 100644
--- a/pkgs/applications/networking/sniffers/wireshark/default.nix
+++ b/pkgs/applications/networking/sniffers/wireshark/default.nix
@@ -61,6 +61,10 @@ in stdenv.mkDerivation {
     # to remove "cycle detected in the references"
     mkdir -p $dev/lib/wireshark
     mv $out/lib/wireshark/cmake $dev/lib/wireshark
+
+    # Point Wireshark_PLUGIN_INSTALL_DIR at the wireshark package
+    sed -i 's|''${CMAKE_CURRENT_LIST_DIR}/../../../|${placeholder "out"}|' $dev/lib/wireshark/cmake/WiresharkConfig.cmake
+
   '' + (if stdenv.isDarwin && withQt then ''
     mkdir -p $out/Applications
     mv $out/bin/Wireshark.app $out/Applications/Wireshark.app
