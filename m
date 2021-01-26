From: "Monson Shao" <holymonson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] darwin.apple-source-releases: better debug
Date: Tue, 26 Jan 2021 11:08:34 +0000
Message-ID: <110840.patch.2157526950fc@nixpkgs.nixlore.dev>
In-Reply-To: <110840@nixpkgs.nixlore.dev>
References: <110840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110840/commits/2157526950fc6edb0059f37f31033504a736bd40
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-source-releases/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/default.nix b/pkgs/os-specific/darwin/apple-source-releases/default.nix
index 234349315421..0dc66051e1f8 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/default.nix
@@ -170,7 +170,7 @@ let
     installCheckPhase = ''
       cd $out/include
 
-      result=$(diff -u "$appleHeadersPath" <(find * -type f | sort) --label "Listed in appleHeaders" --label "Found in \$out/include" || true)
+      result=$(diff -u "$appleHeadersPath" <(find * -type f | sort) --label "Listed in appleHeaders" --label "Found in $out/include" || true)
 
       if [ -z "$result" ]; then
         echo "Apple header list is matched."
@@ -193,7 +193,8 @@ let
   applePackage' = namePath: version: sdkName: sha256: let
     pname = builtins.head (lib.splitString "/" namePath);
     appleDerivation = appleDerivation' pname version sdkName sha256;
-    callPackage = pkgs.newScope (packages // pkgs.darwin // { inherit appleDerivation; });
+
+    callPackage = pkgs.newScope (pkgs.darwin // packages // { inherit appleDerivation; });
   in callPackage (./. + "/${namePath}");
 
   applePackage = namePath: sdkName: sha256: let
