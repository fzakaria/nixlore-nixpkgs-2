From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/22] llvmPackages_13.lldb: enable installCheckPhase, add message
Date: Thu, 31 Mar 2022 23:20:36 +0000
Message-ID: <166730.patch.04c5b9640e56@nixpkgs.nixlore.dev>
In-Reply-To: <166730@nixpkgs.nixlore.dev>
References: <166730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166730/commits/04c5b9640e564d140d18595daff167d7c11fbe55
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable the installCheckPhase, add message to explain if it fails.
---
 pkgs/development/compilers/llvm/13/lldb/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/llvm/13/lldb/default.nix b/pkgs/development/compilers/llvm/13/lldb/default.nix
index 96d8b19ee419..46b20dc56215 100644
--- a/pkgs/development/compilers/llvm/13/lldb/default.nix
+++ b/pkgs/development/compilers/llvm/13/lldb/default.nix
@@ -85,8 +85,11 @@ stdenv.mkDerivation (rec {
 
   doCheck = false;
 
+  doInstallCheck = true;
+
   installCheckPhase = ''
     if [ ! -e "$lib/${python3.sitePackages}/lldb/_lldb.so" ] ; then
+        echo 'ERROR: python files not installed where expected!'
         return 1;
     fi
   '';
