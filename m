From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] tremc: 0.9.2 -> 0.9.3
Date: Fri, 01 Sep 2023 14:29:53 +0000
Message-ID: <252789.patch.7fa6a964053a@nixpkgs.nixlore.dev>
In-Reply-To: <252789@nixpkgs.nixlore.dev>
References: <252789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252789/commits/7fa6a964053a4e2dfca2bddc98e7c844f37c903e
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/tremc/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/p2p/tremc/default.nix b/pkgs/applications/networking/p2p/tremc/default.nix
index 016ff2aa5e00d..48e6a76c29a52 100644
--- a/pkgs/applications/networking/p2p/tremc/default.nix
+++ b/pkgs/applications/networking/p2p/tremc/default.nix
@@ -12,22 +12,22 @@ let
 in
 python3Packages.buildPythonApplication rec {
   pname = "tremc";
-  version = "0.9.2";
+  version = "0.9.3";
   format = "other";
 
   src = fetchFromGitHub {
     owner = "tremc";
     repo = pname;
     rev = version;
-    sha256 = "1fqspp2ckafplahgba54xmx0sjidx1pdzyjaqjhz0ivh98dkx2n5";
+    hash = "sha256-219rntmetmj1JFG+4NyYMFTWmrHKJL7fnLoMIvnTP4Y=";
   };
 
   patches = [
-    # Remove when version >0.9.2 is released
+    # Remove when tremc > 0.9.3 is released
     (fetchpatch {
-      url = "https://github.com/tremc/tremc/commit/bdffff2bd76186a4e3488b83f719fc7f7e3362b6.patch";
-      sha256 = "1zip2skh22v0yyv2hmszxn5jshp9m1jpw0fsyfvmqfxzq7m3czy5";
-      name = "replace-decodestring-with-decodebytes.patch";
+      url = "https://github.com/tremc/tremc/commit/a8aaf9a6728a9ef3d8f13b3603456b0086122891.patch";
+      hash = "sha256-+HYdWTbcpvZqjshdHLZ+Svmr6U/aKFc3sy0aka6rn/A=";
+      name = "support-transmission-4.patch";
     })
   ];
 
@@ -56,5 +56,6 @@ python3Packages.buildPythonApplication rec {
     description = "Curses interface for transmission";
     homepage = "https://github.com/tremc/tremc";
     license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ kashw2 ];
   };
 }
