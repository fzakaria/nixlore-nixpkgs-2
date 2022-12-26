From: "psondej" <patryk.sondej@grupawp.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] llvmPackages_14.lldb: enable installCheckPhase, add message
Date: Mon, 26 Dec 2022 19:05:16 +0000
Message-ID: <207863.patch.ebf377960085@nixpkgs.nixlore.dev>
In-Reply-To: <207863@nixpkgs.nixlore.dev>
References: <207863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207863/commits/ebf3779600859c4154bfd451154bcaa101b88cfd
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/14/lldb/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/14/lldb/default.nix b/pkgs/development/compilers/llvm/14/lldb/default.nix
index 2493dcde0c84..cd28325a5573 100644
--- a/pkgs/development/compilers/llvm/14/lldb/default.nix
+++ b/pkgs/development/compilers/llvm/14/lldb/default.nix
@@ -106,8 +106,15 @@ stdenv.mkDerivation (rec {
 
   doCheck = false;
 
+  doInstallCheck = true;
+
   installCheckPhase = ''
-    if [ ! -e "$lib/${python3.sitePackages}/lldb/_lldb.so" ] ; then
+    if [ ! -e $lib/${python3.sitePackages}/lldb/_lldb*.so ] ; then
+        echo "ERROR: python files not installed where expected!";
+        return 1;
+    fi
+    if [ ! -e "$lib/lib/lua/${lua5_3.luaversion}/lldb.so" ] ; then
+        echo "ERROR: lua files not installed where expected!";
         return 1;
     fi
   '';
