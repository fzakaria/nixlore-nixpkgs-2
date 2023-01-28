From: "Rahul Butani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] spirv-llvm-translator: fix `llvm-spirv` binary on macOS
Date: Sat, 28 Jan 2023 18:42:05 +0000
Message-ID: <213202.patch.c99f1c842c12@nixpkgs.nixlore.dev>
In-Reply-To: <213202@nixpkgs.nixlore.dev>
References: <213202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213202/commits/c99f1c842c12fff2f07a4abe1e11d23b38c900d4
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/spirv-llvm-translator/default.nix          | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/compilers/spirv-llvm-translator/default.nix b/pkgs/development/compilers/spirv-llvm-translator/default.nix
index 8320f49792af..893fd3d373e6 100644
--- a/pkgs/development/compilers/spirv-llvm-translator/default.nix
+++ b/pkgs/development/compilers/spirv-llvm-translator/default.nix
@@ -66,6 +66,15 @@ stdenv.mkDerivation {
     install -D tools/llvm-spirv/llvm-spirv $out/bin/llvm-spirv
   '';
 
+  # On macOS the produced binaries' rpath references the build dir and is *not*
+  # rewritten to the install dir by cmake during installation (when
+  # `CMAKE_SKIP_BUILD_RPATH` is set to `Off`). So, we set rpath ourselves.
+  preFixup = lib.optional stdenv.hostPlatform.isDarwin ''
+    for exe in "$out/bin/"* ; do
+      ${stdenv.cc.targetPrefix}install_name_tool -add_rpath "$out/lib" "$exe"
+    done
+  '';
+
   meta = with lib; {
     homepage    = "https://github.com/KhronosGroup/SPIRV-LLVM-Translator";
     description = "A tool and a library for bi-directional translation between SPIR-V and LLVM IR";
