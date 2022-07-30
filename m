From: "Raphael Borun Das Gupta" <git@raphael.dasgupta.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] kmymoney: inline woobPythonPath
Date: Sat, 30 Jul 2022 14:33:49 +0000
Message-ID: <183973.patch.b371f5b54166@nixpkgs.nixlore.dev>
In-Reply-To: <183973@nixpkgs.nixlore.dev>
References: <183973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183973/commits/b371f5b5416643a42bdcd7fe8cf97dd07c191206
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Apply suggestions from code review)

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/office/kmymoney/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/office/kmymoney/default.nix b/pkgs/applications/office/kmymoney/default.nix
index 4ab433e279af..7a29b4ed3d58 100644
--- a/pkgs/applications/office/kmymoney/default.nix
+++ b/pkgs/applications/office/kmymoney/default.nix
@@ -42,10 +42,8 @@ stdenv.mkDerivation rec {
     python3.pkgs.woob
   ];
 
-  woobPythonPath = [ python3.pkgs.woob ];
-
   postPatch = ''
-    buildPythonPath "$woobPythonPath"
+    buildPythonPath "${python3.pkgs.woob}"
     patchPythonScript "kmymoney/plugins/woob/interface/kmymoneywoob.py"
 
     # Within the embedded Python interpreter, sys.argv is unavailable, so let's
