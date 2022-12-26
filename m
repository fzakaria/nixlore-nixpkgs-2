From: "psondej" <patryk.sondej@grupawp.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] llvmPackages_11.lldb: enable installCheckPhase, add message
Date: Mon, 26 Dec 2022 19:05:13 +0000
Message-ID: <207863.patch.e4d24b7187f6@nixpkgs.nixlore.dev>
In-Reply-To: <207863@nixpkgs.nixlore.dev>
References: <207863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207863/commits/e4d24b7187f61b6de8ffcf4f2b2a1304df36b108
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/11/lldb/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/llvm/11/lldb/default.nix b/pkgs/development/compilers/llvm/11/lldb/default.nix
index 46d6c6628e10..5912323608dc 100644
--- a/pkgs/development/compilers/llvm/11/lldb/default.nix
+++ b/pkgs/development/compilers/llvm/11/lldb/default.nix
@@ -69,8 +69,11 @@ stdenv.mkDerivation (rec {
 
   doCheck = false;
 
+  doInstallCheck = true;
+
   installCheckPhase = ''
     if [ ! -e "$lib/${python3.sitePackages}/lldb/_lldb.so" ] ; then
+        echo "ERROR: python files not installed where expected!";
         return 1;
     fi
   '';
