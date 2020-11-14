From: "hlolli" <hlolli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fetchMavenArtifact: support artifact classifier syntax
Date: Sat, 14 Nov 2020 00:06:32 +0000
Message-ID: <103755.patch.49c789703ccb@nixpkgs.nixlore.dev>
In-Reply-To: <103755@nixpkgs.nixlore.dev>
References: <103755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103755/commits/49c789703ccb70acebfaec4388f543a9ad63520a
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fetchmavenartifact/default.nix            | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/fetchmavenartifact/default.nix b/pkgs/build-support/fetchmavenartifact/default.nix
index 583a9ea396cf..2058600960ae 100644
--- a/pkgs/build-support/fetchmavenartifact/default.nix
+++ b/pkgs/build-support/fetchmavenartifact/default.nix
@@ -36,19 +36,28 @@ assert (repos != []) || (url != "") || (urls != []);
 
 
 let
+  classifierSplit =
+    with stdenv.lib.strings;
+      splitString "$" artifactId;
+  artifactId_ = builtins.head classifierSplit;
+  classifier =
+    with stdenv.lib;
+      if builtins.length classifierSplit > 1
+      then concatStrings ["-" (builtins.elemAt classifierSplit 1)]
+      else "";
   name_ =
     with stdenv.lib; concatStrings [
       (replaceChars ["."] ["_"] groupId) "_"
-      (replaceChars ["."] ["_"] artifactId) "-"
+      (replaceChars ["."] ["_"] artifactId_) "-"
       version
     ];
   mkJarUrl = repoUrl:
     with stdenv.lib; concatStringsSep "/" [
       (removeSuffix "/" repoUrl)
       (replaceChars ["."] ["/"] groupId)
-      artifactId
+      artifactId_
       version
-      "${artifactId}-${version}.jar"
+      "${artifactId_}-${version}${classifier}.jar"
     ];
   urls_ =
     if url != "" then [url]
@@ -57,7 +66,7 @@ let
   jar =
     fetchurl (
       builtins.removeAttrs args ["groupId" "artifactId" "version" "repos" "url" ]
-        // { urls = urls_; name = "${name_}.jar"; }
+        // { urls = urls_; name = "${name_}${classifier}.jar"; }
     );
 in
   stdenv.mkDerivation {
@@ -67,7 +76,7 @@ in
     # packages packages that mention this derivation in their buildInputs.
     installPhase = ''
       mkdir -p $out/share/java
-      ln -s ${jar} $out/share/java/${artifactId}-${version}.jar
+      ln -s ${jar} $out/share/java/${artifactId_}-${version}${classifier}.jar
     '';
     # We also add a `jar` attribute that can be used to easily obtain the path
     # to the downloaded jar file.
