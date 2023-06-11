From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libopus: add ffmpeg as reverse dependencies to passthru.tests
Date: Sun, 11 Jun 2023 19:43:26 +0000
Message-ID: <237243.patch.46c81a5e6b42@nixpkgs.nixlore.dev>
In-Reply-To: <237243@nixpkgs.nixlore.dev>
References: <237243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237243/commits/46c81a5e6b42f3c217eda8f17b460ffbb99ff83a
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libopus/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/libopus/default.nix b/pkgs/development/libraries/libopus/default.nix
index b5e5c9e3bd2c..6c6e55a528e4 100644
--- a/pkgs/development/libraries/libopus/default.nix
+++ b/pkgs/development/libraries/libopus/default.nix
@@ -7,6 +7,9 @@
 , ninja
 , fixedPoint ? false
 , withCustomModes ? true
+
+# tests
+, ffmpeg-headless
 }:
 
 stdenv.mkDerivation rec {
@@ -49,6 +52,10 @@ stdenv.mkDerivation rec {
 
   doCheck = !stdenv.isi686 && !stdenv.isAarch32; # test_unit_LPC_inv_pred_gain fails
 
+  passthru.tests = {
+    inherit ffmpeg-headless;
+  };
+
   meta = with lib; {
     description = "Open, royalty-free, highly versatile audio codec";
     homepage = "https://opus-codec.org/";
