From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fetchzip: cleanup and improve metrics
Date: Sat, 05 Aug 2023 19:11:40 +0000
Message-ID: <247375.patch.2695b1b33397@nixpkgs.nixlore.dev>
In-Reply-To: <247375@nixpkgs.nixlore.dev>
References: <247375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247375/commits/2695b1b333976e0f32bfcaf613f7720211e20439
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Metrics diff on nix 2.15:

```
-0.08% envs.bytes | 10073544800 -> 10065745672
-0.12% envs.elements | 497902132 -> 497298629
-0.05% envs.number | 380645484 -> 380459790
-1.12% gc.heapSize | 10574036992 -> 10456596480
-0.12% gc.totalBytes | 42307787504 -> 42256723648
-0.07% list.bytes | 1070270408 -> 1069527800
-0.07% list.elements | 133783801 -> 133690975
-0.11% nrAvoided | 408522173 -> 408060497
-0.04% nrFunctionCalls | 340646371 -> 340507104
0.07% nrLookups | 271271613 -> 271455668
-0.13% nrOpUpdateValuesCopied | 275856430 -> 275498155
-0.32% nrOpUpdates | 14691711 -> 14645298
-0.00% nrPrimOpCalls | 188724715 -> 188724689
-0.04% nrThunks | 464283766 -> 464098009
-0.08% sets.bytes | 8799927280 -> 8792730448
-0.08% sets.elements | 476306506 -> 475949530
-0.13% sets.number | 73688949 -> 73596123
-0.00% symbols.bytes | 2474550 -> 2474539
-0.00% symbols.number | 167889 -> 167888
-0.03% values.bytes | 13257964272 -> 13253506104
-0.03% values.number | 552415178 -> 552229421
```
---
 pkgs/build-support/fetchzip/default.nix | 62 ++++++++++---------------
 1 file changed, 24 insertions(+), 38 deletions(-)

diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
index e980f9d65214..4d9d7f286b9e 100644
--- a/pkgs/build-support/fetchzip/default.nix
+++ b/pkgs/build-support/fetchzip/default.nix
@@ -7,41 +7,26 @@
 
 { lib, fetchurl, unzip, glibcLocalesUtf8 }:
 
-{ # Optionally move the contents of the unpacked tree up one level.
-  stripRoot ? true
-, url ? ""
-, urls ? []
-, extraPostFetch ? ""
-, postFetch ? ""
-, name ? "source"
-, pname ? ""
-, version ? ""
-, nativeBuildInputs ? [ ]
-, # Allows to set the extension for the intermediate downloaded
-  # file. This can be used as a hint for the unpackCmdHooks to select
-  # an appropriate unpacking tool.
-  extension ? null
-, ... } @ args:
+{ name ? "source"
+
+# Optionally move the contents of the unpacked tree up one level.
+#, stripRoot ? true
 
+# This allows to set the extension for the intermediate downloaded
+# file. This can be used as a hint for the unpackCmdHooks to select
+# an appropriate unpacking tool.
+#, extension ? null
 
-lib.warnIf (extraPostFetch != "") "use 'postFetch' instead of 'extraPostFetch' with 'fetchzip' and 'fetchFromGitHub'."
+# the rest are given to fetchurl as is
+, ... } @ args:
 
-(let
-  tmpFilename =
-    if extension != null
-    then "download.${extension}"
-    else baseNameOf (if url != "" then url else builtins.head urls);
-in
+assert (args ? extraPostFetch)
+       -> (lib.warn "use 'postFetch' instead of 'extraPostFetch' with 'fetchzip' and 'fetchFromGitHub'." true);
 
-fetchurl ((
-  if (pname != "" && version != "") then
-    {
-      name = "${pname}-${version}";
-      inherit pname version;
-    }
-  else
-    { inherit name; }
-) // {
+fetchurl (removeAttrs args [
+  "stripRoot" "extraPostFetch" "extension"
+] // {
+  name = if (args ? pname && args ? version) then "${args.pname}-${args.version}" else name;
   recursiveHash = true;
 
   downloadToTemp = true;
@@ -49,7 +34,7 @@ fetchurl ((
   # Have to pull in glibcLocalesUtf8 for unzip in setup-hook.sh to handle
   # UTF-8 aware locale:
   #   https://github.com/NixOS/nixpkgs/issues/176225#issuecomment-1146617263
-  nativeBuildInputs = [ unzip glibcLocalesUtf8 ] ++ nativeBuildInputs;
+  nativeBuildInputs = [ unzip glibcLocalesUtf8 ] ++ (args.nativeBuildInputs or []);
 
   postFetch =
     ''
@@ -57,12 +42,14 @@ fetchurl ((
       mkdir "$unpackDir"
       cd "$unpackDir"
 
-      renamed="$TMPDIR/${tmpFilename}"
+      renamed="$TMPDIR/${if args ? extension
+        then "download.${args.extension}"
+        else baseNameOf (args.url or (builtins.head args.urls))}"
       mv "$downloadedFile" "$renamed"
       unpackFile "$renamed"
       chmod -R +w "$unpackDir"
     ''
-    + (if stripRoot then ''
+    + (if args.stripRoot or true then ''
       if [ $(ls -A "$unpackDir" | wc -l) != 1 ]; then
         echo "error: zip file must contain a single file or directory."
         echo "hint: Pass stripRoot=false; to fetchzip to assume flat list of files."
@@ -77,9 +64,8 @@ fetchurl ((
       mv "$unpackDir" "$out"
     '')
     + ''
-      ${postFetch}
-    '' + ''
-      ${extraPostFetch}
+      ${args.postFetch or ""}
+      ${args.extraPostFetch or ""}
     ''
 
     # Remove non-owner write permissions
@@ -87,4 +73,4 @@ fetchurl ((
     + ''
       chmod 755 "$out"
     '';
-} // removeAttrs args [ "stripRoot" "extraPostFetch" "postFetch" "extension" "nativeBuildInputs" ]))
+})
