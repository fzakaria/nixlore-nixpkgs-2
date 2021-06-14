From: "Theodore Witkamp" <theodore.witkamp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] irony-server: Fixed build
Date: Mon, 14 Jun 2021 22:08:46 +0000
Message-ID: <126893.patch.a3ac51c18850@nixpkgs.nixlore.dev>
In-Reply-To: <126893@nixpkgs.nixlore.dev>
References: <126893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126893/commits/a3ac51c1885030cdd3f5aee9a3f72b0424768317
X-GitHub-Login: witkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/irony-server/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/irony-server/default.nix b/pkgs/development/tools/irony-server/default.nix
index 592c42f177ea..192a33ad7ca7 100644
--- a/pkgs/development/tools/irony-server/default.nix
+++ b/pkgs/development/tools/irony-server/default.nix
@@ -1,11 +1,11 @@
-{ lib, stdenv, cmake, llvmPackages, irony }:
+{ lib, stdenv, cmake, llvmPackages, llvm, irony }:
 
 stdenv.mkDerivation {
   pname = "irony-server";
   inherit (irony) src version;
 
-  nativeBuildInputs = [ cmake llvmPackages.llvm.dev ];
-  buildInputs = [ llvmPackages.libclang llvmPackages.llvm ];
+  nativeBuildInputs = [ cmake llvm ];
+  buildInputs = [ llvmPackages.libclang ];
 
   dontUseCmakeBuildDir = true;
 
