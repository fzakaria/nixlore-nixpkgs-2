From: "Steven Keuchel" <steven.keuchel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mbuffer: fix cross compilation
Date: Sun, 04 Dec 2022 20:27:58 +0000
Message-ID: <204530.patch.d911353cf8af@nixpkgs.nixlore.dev>
In-Reply-To: <204530@nixpkgs.nixlore.dev>
References: <204530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204530/commits/d911353cf8af68ca67f24fe193a6bcdfe12d598f
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/mbuffer/default.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/misc/mbuffer/default.nix b/pkgs/tools/misc/mbuffer/default.nix
index f01a0c6d4d54..c7f14cf6a582 100644
--- a/pkgs/tools/misc/mbuffer/default.nix
+++ b/pkgs/tools/misc/mbuffer/default.nix
@@ -16,18 +16,11 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     openssl
+  ];
+  nativeBuildInputs = [
     which
   ];
 
-  # The mbuffer configure scripts fails to recognize the correct
-  # objdump binary during cross-building for foreign platforms.
-  # The correct objdump is exposed via the environment variable
-  # $OBJDUMP, which should be used in such cases.
-  preConfigure = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
-    substituteInPlace configure \
-      --replace "OBJDUMP=$ac_cv_path_OBJDUMP" 'OBJDUMP=''${OBJDUMP}'
-  '';
-
   doCheck = true;
 
   meta = with lib; {
