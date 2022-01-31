From: "Sebastian Neubauer" <Sebastian.Neubauer@amd.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spirv-cross: MoltenVK-1.1.5 -> unstable-2022-06-17
Date: Mon, 31 Jan 2022 10:06:33 +0000
Message-ID: <157499.patch.dfb3787ccbc3@nixpkgs.nixlore.dev>
In-Reply-To: <157499@nixpkgs.nixlore.dev>
References: <157499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157499/commits/dfb3787ccbc334c52394b17796a01c32d3a6008d
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

spirv-cross does not release versions anymore, so just update to the
latest commit.
---
 pkgs/tools/graphics/spirv-cross/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/graphics/spirv-cross/default.nix b/pkgs/tools/graphics/spirv-cross/default.nix
index 0c5b936093cb..e61ed88479d8 100644
--- a/pkgs/tools/graphics/spirv-cross/default.nix
+++ b/pkgs/tools/graphics/spirv-cross/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "spirv-cross";
-  version = "MoltenVK-1.1.5";
+  version = "unstable-2022-06-17";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "SPIRV-Cross";
-    rev = version;
-    sha256 = "/t6hAlGY3+bddWg5ERFbqeU4/MAjq+/AEVv1Jy2C0HA=";
+    rev = "99b59b35288c95fa7352158930cc068705d3c2e3";
+    hash = "sha256-BLgVNs2V4bGe+ePrrcw9X71uKy7w3p67aBf32nFIKvc=";
   };
 
   nativeBuildInputs = [ cmake python3 ];
@@ -16,7 +16,6 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "A tool designed for parsing and converting SPIR-V to other shader languages";
     homepage = "https://github.com/KhronosGroup/SPIRV-Cross";
-    changelog = "https://github.com/KhronosGroup/SPIRV-Cross/releases/tag/${version}";
     platforms = platforms.all;
     license = licenses.asl20;
     maintainers = with maintainers; [ Flakebi ];
