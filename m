From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] fasd: compatibility with environment.shellFiles
Date: Tue, 09 Jun 2020 16:17:32 +0000
Message-ID: <89943.patch.697088684d6b@nixpkgs.nixlore.dev>
In-Reply-To: <89943@nixpkgs.nixlore.dev>
References: <89943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89943/commits/697088684d6bf18bb0fe9df054d4dcf5c7de1cf3
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/fasd/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/fasd/default.nix b/pkgs/tools/misc/fasd/default.nix
index 6c2cbd257442..03bdbf3c9b94 100644
--- a/pkgs/tools/misc/fasd/default.nix
+++ b/pkgs/tools/misc/fasd/default.nix
@@ -1,6 +1,8 @@
 { stdenv, fetchFromGitHub } :
 
-stdenv.mkDerivation rec {
+let
+  shells = [ "bash" "fish" "zsh" ];
+in stdenv.mkDerivation rec {
   pname = "fasd";
   name = "${pname}-unstable-2016-08-11";
 
@@ -11,8 +13,14 @@ stdenv.mkDerivation rec {
     sha256 = "0i22qmhq3indpvwbxz7c472rdyp8grag55x7iyjz8gmyn8gxjc11";
   };
 
+  outputs = [ "out" ]
+    ++ map (sh:"${sh}_interactiveShellInit") shells;
+
   installPhase = ''
     PREFIX=$out make install
+    ${stdenv.lib.concatMapStrings (sh: ''
+      ln $out/bin/fasd $${sh}_interactiveShellInit
+    '') shells}
   '';
 
   meta = {
