From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/61] wav2letter_0_2: use flashlight_0_3
Date: Mon, 30 Jan 2023 10:02:06 +0000
Message-ID: <213532.patch.c81f1393f630@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/c81f1393f63092d1a476a56cd7aa5f08f1ee9cc1
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/accessibility/talon/wav2letter_0_2.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/accessibility/talon/wav2letter_0_2.nix b/pkgs/applications/accessibility/talon/wav2letter_0_2.nix
index e1130fcff2d8..7021e7de1d02 100644
--- a/pkgs/applications/accessibility/talon/wav2letter_0_2.nix
+++ b/pkgs/applications/accessibility/talon/wav2letter_0_2.nix
@@ -4,7 +4,7 @@
 , cmake
 , arrayfire
 , glog
-, flashlight
+, flashlight_0_3
 }:
 
 stdenv.mkDerivation rec {
@@ -27,7 +27,9 @@ stdenv.mkDerivation rec {
   buildInputs = [
     arrayfire
     glog
-    flashlight # TODO? use old version for wav2letter 0.2
+    # Use Flashlight's 0.3 branch
+    # https://github.com/flashlight/wav2letter/blob/93bffaef9caa9c8711ff383c1fce338e5cb5a506/CMakeLists.txt#L12
+    flashlight_0_3
   ];
 
   meta = {
