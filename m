From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] runCommandNoCC -> runCommand
Date: Sat, 05 Aug 2023 01:05:23 +0000
Message-ID: <247253.patch.a2905d0caebc@nixpkgs.nixlore.dev>
In-Reply-To: <247253@nixpkgs.nixlore.dev>
References: <247253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247253/commits/a2905d0caebceeda7d6ba8f14d3113487cdf1537
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/cling/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
index 4ffeb12b00ff..f59c1910a6ff 100644
--- a/pkgs/development/interpreters/cling/default.nix
+++ b/pkgs/development/interpreters/cling/default.nix
@@ -8,7 +8,7 @@
 , makeWrapper
 , ncurses
 , python3
-, runCommandNoCC
+, runCommand
 , zlib
 
 # *NOT* from LLVM 9!
@@ -35,7 +35,7 @@ let
   stdenv = clangStdenv;
 
   # The LLVM 9 headers have a couple bugs we need to patch
-  fixedLlvmDev = runCommandNoCC "llvm-dev-${llvmPackages_9.llvm.version}" { buildInputs = [git]; } ''
+  fixedLlvmDev = runCommand "llvm-dev-${llvmPackages_9.llvm.version}" { buildInputs = [git]; } ''
     mkdir $out
     cp -r ${llvmPackages_9.llvm.dev}/include $out
     cd $out
@@ -161,7 +161,7 @@ let
 
 in
 
-runCommandNoCC "cling-${unwrapped.version}" {
+runCommand "cling-${unwrapped.version}" {
   nativeBuildInputs = [ makeWrapper ];
   inherit unwrapped flags;
   inherit (unwrapped) meta;
