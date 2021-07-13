From: "kvtb" <76634406+kvtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Update pkgs/development/compilers/spirv-llvm-translator/default.nix
Date: Tue, 13 Jul 2021 20:16:49 +0000
Message-ID: <130127.patch.7597d55ad018@nixpkgs.nixlore.dev>
In-Reply-To: <130127@nixpkgs.nixlore.dev>
References: <130127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130127/commits/7597d55ad018d716ccb75dbd9f3e312a0de7c078
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/compilers/spirv-llvm-translator/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/spirv-llvm-translator/default.nix b/pkgs/development/compilers/spirv-llvm-translator/default.nix
index 6d9fde1a7acd..ff8ed79455c4 100644
--- a/pkgs/development/compilers/spirv-llvm-translator/default.nix
+++ b/pkgs/development/compilers/spirv-llvm-translator/default.nix
@@ -30,7 +30,9 @@ llvmPackages_12.stdenv.mkDerivation rec {
 
   doCheck = true;
 
-  postInstall = "install -Dm755 tools/llvm-spirv/llvm-spirv -t ${placeholder "out"}/bin";
+  postInstall = ''
+    install -Dm755 tools/llvm-spirv/llvm-spirv -t ${placeholder "out"}/bin
+  '';
 
   meta = with lib; {
     homepage    = "https://github.com/KhronosGroup/SPIRV-LLVM-Translator";
