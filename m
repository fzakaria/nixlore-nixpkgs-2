From: "TilCreator" <tilcreator@tc-j.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] libclc: move python3 back to nativeBuildInputs
Date: Thu, 28 Jan 2021 22:40:36 +0000
Message-ID: <111065.patch.8d2f494d9ea7@nixpkgs.nixlore.dev>
In-Reply-To: <111065@nixpkgs.nixlore.dev>
References: <111065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111065/commits/8d2f494d9ea7fef24a7556b015ac03982106a103
X-GitHub-Login: TilCreator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libclc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libclc/default.nix b/pkgs/development/libraries/libclc/default.nix
index 4d7ddc184f75..7dac2c2122b2 100644
--- a/pkgs/development/libraries/libclc/default.nix
+++ b/pkgs/development/libraries/libclc/default.nix
@@ -23,8 +23,8 @@ stdenv.mkDerivation rec {
     sed -i 's,find_program( LLVM_CLANG clang PATHS ''${LLVM_BINDIR} NO_DEFAULT_PATH ),find_program( LLVM_CLANG clang PATHS "${clang-unwrapped}/bin" NO_DEFAULT_PATH ),' CMakeLists.txt
   '';
 
-  nativeBuildInputs = [ cmake ninja ];
-  buildInputs = [ llvm clang clang-unwrapped python3 ];
+  nativeBuildInputs = [ cmake ninja python3 ];
+  buildInputs = [ llvm clang clang-unwrapped ];
   enableParallelBuilding = true;
 
   meta = with lib; {
