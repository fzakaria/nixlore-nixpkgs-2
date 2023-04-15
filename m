From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchpatch: add sortHunks
Date: Sat, 15 Apr 2023 13:10:56 +0000
Message-ID: <226279.patch.e062e8332b88@nixpkgs.nixlore.dev>
In-Reply-To: <226279@nixpkgs.nixlore.dev>
References: <226279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226279/commits/e062e8332b886faf36fe3a7cf11662391f671335
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When fetchpatch sorts hunks, it can move hunks that change a file before the hunk that creates the file.
> This can cause the patch to fail to apply when patch attempts to modify a file that doesn't exist yet.
---
 pkgs/build-support/fetchpatch/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchpatch/default.nix b/pkgs/build-support/fetchpatch/default.nix
index a3ca6685147d..54ae99051c92 100644
--- a/pkgs/build-support/fetchpatch/default.nix
+++ b/pkgs/build-support/fetchpatch/default.nix
@@ -14,6 +14,7 @@
 , includes ? []
 , revert ? false
 , postFetch ? ""
+, sortHunks ? true
 , ...
 }@args:
 let
@@ -51,7 +52,7 @@ fetchurl ({
     "${patchutils}/bin/lsdiff" \
       ${lib.optionalString (relative != null) "-p1 -i ${lib.escapeShellArg relative}/'*'"} \
       "$out" \
-    | sort -u | sed -e 's/[*?]/\\&/g' \
+    ${lib.optionalString sortHunks "| sort -u"} | sed -e 's/[*?]/\\&/g' \
     | xargs -I{} \
       "${patchutils}/bin/filterdiff" \
       --include={} \
@@ -89,5 +90,5 @@ fetchurl ({
   '' + postFetch;
 } // builtins.removeAttrs args [
   "relative" "stripLen" "decode" "extraPrefix" "excludes" "includes" "revert"
-  "postFetch"
+  "postFetch" "sortHunks"
 ])
