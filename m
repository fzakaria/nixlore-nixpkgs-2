From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libopus: fix build
Date: Sun, 11 Jun 2023 11:27:05 +0000
Message-ID: <237177.patch.5fbb9cffb19f@nixpkgs.nixlore.dev>
In-Reply-To: <237177@nixpkgs.nixlore.dev>
References: <237177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237177/commits/5fbb9cffb19f037ecbe98fd65da0833cbe81b8dd
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libopus/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/libopus/default.nix b/pkgs/development/libraries/libopus/default.nix
index 7694412efe03..8b7d1261f552 100644
--- a/pkgs/development/libraries/libopus/default.nix
+++ b/pkgs/development/libraries/libopus/default.nix
@@ -17,6 +17,10 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-ybMrQlO+WuY9H/Fu6ga5S18PKVG3oCrO71jjo85JxR8=";
   };
 
+  postPatch = ''
+    patchShebangs meson/
+  '';
+
   outputs = [ "out" "dev" ];
 
   nativeBuildInputs = [
@@ -32,10 +36,6 @@ stdenv.mkDerivation rec {
     (lib.mesonEnable "docs" false)
   ];
 
-  preBuild = ''
-    patchShebangs meson/get-version.py
-  '';
-
   doCheck = !stdenv.isi686 && !stdenv.isAarch32; # test_unit_LPC_inv_pred_gain fails
 
   meta = with lib; {
