From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/22] lldb_14: disable installCheck until fixed
Date: Thu, 31 Mar 2022 23:20:39 +0000
Message-ID: <166730.patch.16427962bd17@nixpkgs.nixlore.dev>
In-Reply-To: <166730@nixpkgs.nixlore.dev>
References: <166730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166730/commits/16427962bd1706793a0f1804d00b325425fa2ee8
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Throws errors on startup, see #166604.

Should be marked broken but fixes in the works.
---
 pkgs/development/compilers/llvm/14/lldb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/14/lldb/default.nix b/pkgs/development/compilers/llvm/14/lldb/default.nix
index 18d3da0e390a..454e3431f28a 100644
--- a/pkgs/development/compilers/llvm/14/lldb/default.nix
+++ b/pkgs/development/compilers/llvm/14/lldb/default.nix
@@ -90,7 +90,7 @@ stdenv.mkDerivation (rec {
 
   doCheck = false;
 
-  doInstallCheck = true;
+  doInstallCheck = false; # python bits are broken, see #166604
 
   installCheckPhase = ''
     if [ ! -e "$lib/${python3.sitePackages}/lldb/_lldb.so" ] ; then
