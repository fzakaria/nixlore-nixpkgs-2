From: "Alexander Shpilkin" <ashpilkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/74] bcg729: fix path in pkg-config file
Date: Sun, 17 Jul 2022 18:47:18 +0000
Message-ID: <181875.patch.da6a95493f41@nixpkgs.nixlore.dev>
In-Reply-To: <181875@nixpkgs.nixlore.dev>
References: <181875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181875/commits/da6a95493f416883f2d6b33cbe2ee3c3305110e1
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/bcg729/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/bcg729/default.nix b/pkgs/development/libraries/bcg729/default.nix
index 125512c3fed6..ff5840b8373f 100644
--- a/pkgs/development/libraries/bcg729/default.nix
+++ b/pkgs/development/libraries/bcg729/default.nix
@@ -18,6 +18,11 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace '\$'{exec_prefix}/'$'{CMAKE_INSTALL_LIBDIR} '$'{CMAKE_INSTALL_FULL_LIBDIR}
+  '';
+
   meta = with lib; {
     description = "Opensource implementation of both encoder and decoder of the ITU G729 Annex A/B speech codec";
     homepage = "https://linphone.org/technical-corner/bcg729";
