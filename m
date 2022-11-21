From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] Take only the include dir from llvmPackages_9.llvm.dev
Date: Mon, 21 Nov 2022 00:25:33 +0000
Message-ID: <202114.patch.978e32e8b56d@nixpkgs.nixlore.dev>
In-Reply-To: <202114@nixpkgs.nixlore.dev>
References: <202114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202114/commits/978e32e8b56dec34d26fc13d828e21c6c8fc61f8
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/cling/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
index 3e394daf5fd8..427f8caa4361 100644
--- a/pkgs/development/interpreters/cling/default.nix
+++ b/pkgs/development/interpreters/cling/default.nix
@@ -17,7 +17,8 @@
 let
   # The LLVM 9 headers have a couple bugs we need to patch
   fixedLlvmDev = runCommand "llvm-dev-${llvmPackages_9.llvm.version}" { buildInputs = [git]; } ''
-    cp -r ${llvmPackages_9.llvm.dev} $out
+    mkdir $out
+    cp -r ${llvmPackages_9.llvm.dev}/include $out
     cd $out
     chmod -R u+w include
     git apply ${./fix-llvm-include.patch}
