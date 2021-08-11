From: "Charles Duffy" <charles@dyfis.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtl8814au: switch to actively-maintained aircrack driver
Date: Wed, 11 Aug 2021 03:52:47 +0000
Message-ID: <133447.patch.20a008df186b@nixpkgs.nixlore.dev>
In-Reply-To: <133447@nixpkgs.nixlore.dev>
References: <133447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133447/commits/20a008df186baa375d7ebbec6ade62dd274b62a5
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/rtl8814au/default.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/os-specific/linux/rtl8814au/default.nix b/pkgs/os-specific/linux/rtl8814au/default.nix
index 2b0fb9622a4b..973fc6a89f53 100644
--- a/pkgs/os-specific/linux/rtl8814au/default.nix
+++ b/pkgs/os-specific/linux/rtl8814au/default.nix
@@ -1,14 +1,14 @@
 { lib, stdenv, fetchFromGitHub, kernel }:
 
-stdenv.mkDerivation {
-  pname = "rtl8814au";
-  version = "${kernel.version}-unstable-2021-05-18";
+stdenv.mkDerivation rec {
+  name = "rtl8814au-${kernel.version}-${version}";
+  version = "5.8.51";
 
   src = fetchFromGitHub {
-    owner = "morrownr";
-    repo = "8814au";
-    rev = "388786c864f9b1437fc4d934b1eccf6d7f1e1355";
-    sha256 = "sha256-2EnheODPFWTGN/fz45LWRSOGeV6pTENEUrehahj+PJ4=";
+    owner = "aircrack-ng";
+    repo = "rtl8814au";
+    rev = "bdf80b5a932d5267cd1aff66fee8ac244cd38777";
+    sha256 = "07m1wg2xbi60x1l1qcn7xbb7m2lfa9af61q2llqryx30m9rk2idk";
   };
 
   buildInputs = kernel.moduleBuildDependencies;
@@ -31,8 +31,9 @@ stdenv.mkDerivation {
 
   meta = with lib; {
     description = "Realtek 8814AU USB WiFi driver";
-    homepage = "https://github.com/morrownr/8814au";
+    homepage = "https://github.com/aircrack-ng/rtl8814au";
     license = licenses.gpl2Only;
-    maintainers = [ maintainers.lassulus ];
+    maintainers = [ maintainers.lassulus maintainers.chaduffy ];
+    platforms = [ "x86_64-linux" ];
   };
 }
