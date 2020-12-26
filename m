From: "Andreas" <hamburger1984@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/40] partition-manager: 3.3.1 -> 4.2.0
Date: Sat, 26 Dec 2020 21:04:38 +0000
Message-ID: <107666.patch.36cdc6d65611@nixpkgs.nixlore.dev>
In-Reply-To: <107666@nixpkgs.nixlore.dev>
References: <107666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107666/commits/36cdc6d656114699f72bd254c553f00314d64a97
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/partition-manager/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/partition-manager/default.nix b/pkgs/tools/misc/partition-manager/default.nix
index 1a779616ab83..67ae63962757 100644
--- a/pkgs/tools/misc/partition-manager/default.nix
+++ b/pkgs/tools/misc/partition-manager/default.nix
@@ -8,19 +8,23 @@ let
   pname = "partitionmanager";
 in mkDerivation rec {
   name = "${pname}-${version}";
-  version = "3.3.1";
+  version = "4.2.0";
 
   src = fetchurl {
     url = "mirror://kde/stable/${pname}/${version}/src/${name}.tar.xz";
-    sha256 = "0jhggb4xksb0k0mj752n6pz0xmccnbzlp984xydqbz3hkigra1si";
+    sha256 = "e9096dd5ce3b11e93a4e45960734f2059609d637e1b70b02f57e6ae61e8884f8";
   };
 
   enableParallelBuilding = true;
 
   nativeBuildInputs = [ extra-cmake-modules kdoctools wrapGAppsHook wrapQtAppsHook ];
 
+  cmakeFlags = [
+    "-DKPMCORE_INCLUDE_DIR=${lib.getDev kpmcore}/include/kpmcore"
+  ];
+
   # refer to kpmcore for the use of eject
-  buildInputs = [ eject libatasmart util-linux ];
+  buildInputs = [ eject libatasmart util-linux kpmcore ];
   propagatedBuildInputs = [ kconfig kcrash kinit kpmcore ];
 
   meta = with lib; {
