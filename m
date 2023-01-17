From: =?utf-8?q?Jean-Fran=C3=A7ois_Roche?= <jfroche@affinitic.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/systems/parse.nix: mkSkeletonFromList: improve error message
Date: Tue, 17 Jan 2023 09:47:33 +0000
Message-ID: <211213.patch.8e241fe5a034@nixpkgs.nixlore.dev>
In-Reply-To: <211213@nixpkgs.nixlore.dev>
References: <211213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211213/commits/8e241fe5a0342784f25edcfab1e11c96800ae932
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Include the system string in the error message to give a bit more context to
the user.
---
 lib/systems/parse.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 8fb13af1f530..9001a6042b6d 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -413,7 +413,7 @@ rec {
   mkSkeletonFromList = l: {
     "1" = if elemAt l 0 == "avr"
       then { cpu = elemAt l 0; kernel = "none"; abi = "unknown"; }
-      else throw "Target specification with 1 components is ambiguous";
+      else throw "system string '${lib.concatStringsSep "-" l}' with 1 components is ambiguous";
     "2" = # We only do 2-part hacks for things Nix already supports
       if elemAt l 1 == "cygwin"
         then { cpu = elemAt l 0;                      kernel = "windows";  abi = "cygnus";   }
@@ -449,10 +449,10 @@ rec {
                  then "windows"  # autotools breaks on -gnu for window
                  else elemAt l 2;
       }
-      else throw "Target specification with 3 components is ambiguous";
+      else throw "system string '${lib.concatStringsSep "-" l}' with 3 components is ambiguous";
     "4" =    { cpu = elemAt l 0; vendor = elemAt l 1; kernel = elemAt l 2; abi = elemAt l 3; };
   }.${toString (length l)}
-    or (throw "system string has invalid number of hyphen-separated components");
+    or (throw "system string '${lib.concatStringsSep "-" l}' has invalid number of hyphen-separated components");
 
   # This should revert the job done by config.guess from the gcc compiler.
   mkSystemFromSkeleton = { cpu
