From: "Chris Warburton" <chris@zipabout.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchMavenArtifact: add support for arbitrary "type" (file extension)
Date: Sun, 08 Jan 2023 16:12:29 +0000
Message-ID: <209711.patch.9999b87650cf@nixpkgs.nixlore.dev>
In-Reply-To: <209711@nixpkgs.nixlore.dev>
References: <209711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209711/commits/9999b87650cf39a123d3e2616e491466f649aa32
X-GitHub-Login: chriswarbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fetchMavenArtifact was hard-coded to fetch .jar files, but most Maven projects
also provide .pom files (XML metadata), and some provide others like .war, etc.

Maven terminology calls these 'types', so this commit adds a 'type' argument to
fetchMavenArtifact; defaulting to "jar" to preserve existing behaviour.
---
 .../fetchmavenartifact/default.nix            | 30 +++++++++++--------
 1 file changed, 17 insertions(+), 13 deletions(-)

diff --git a/pkgs/build-support/fetchmavenartifact/default.nix b/pkgs/build-support/fetchmavenartifact/default.nix
index efdbd0decf95..7b6398e7c31e 100644
--- a/pkgs/build-support/fetchmavenartifact/default.nix
+++ b/pkgs/build-support/fetchmavenartifact/default.nix
@@ -19,10 +19,12 @@ args@
   version
 , # Example: "jdk11"
   classifier ? null
+, # Example: "pom"
+  type ? "jar"
 , # List of maven repositories from where to fetch the artifact.
   # Example: [ http://oss.sonatype.org/content/repositories/public ].
   repos ? defaultRepos
-  # The `url` and `urls` parameters, if specified should point to the JAR
+  # The `url` and `urls` parameters, if specified should point to the artifact
   # file and will take precedence over the `repos` parameter. Only one of `url`
   # and `urls` can be specified, not both.
 , url ? ""
@@ -43,34 +45,36 @@ let
       (lib.replaceStrings ["."] ["_"] artifactId) "-"
       version
     ];
-  mkJarUrl = repoUrl:
+  mkArtifactUrl = repoUrl:
     lib.concatStringsSep "/" [
       (lib.removeSuffix "/" repoUrl)
       (lib.replaceStrings ["."] ["/"] groupId)
       artifactId
       version
-      "${artifactId}-${version}${lib.optionalString (!isNull classifier) "-${classifier}"}.jar"
+      "${artifactId}-${version}${
+        lib.optionalString (!isNull classifier) "-${classifier}"
+      }.${type}"
     ];
   urls_ =
     if url != "" then [url]
     else if urls != [] then urls
-    else map mkJarUrl repos;
-  jar =
+    else map mkArtifactUrl repos;
+  artifact =
     fetchurl (
-      builtins.removeAttrs args ["groupId" "artifactId" "version" "classifier" "repos" "url" ]
-        // { urls = urls_; name = "${name_}.jar"; }
+      builtins.removeAttrs args
+        ["groupId" "artifactId" "version" "classifier" "repos" "type" "url"]
+        // { urls = urls_; name = "${name_}.${type}"; }
     );
 in
   stdenv.mkDerivation {
     name = name_;
     phases = "installPhase fixupPhase";
-    # By moving the jar to $out/share/java we make it discoverable by java
-    # packages packages that mention this derivation in their buildInputs.
+    # By moving the artifact to $out/share/java we make it discoverable by java
+    # packages that mention this derivation in their buildInputs.
     installPhase = ''
       mkdir -p $out/share/java
-      ln -s ${jar} $out/share/java/${artifactId}-${version}.jar
+      ln -s ${artifact} $out/share/java/${artifactId}-${version}.${type}
     '';
-    # We also add a `jar` attribute that can be used to easily obtain the path
-    # to the downloaded jar file.
-    passthru.jar = jar;
+    # We also add an attribute to easily obtain the path to the artifact
+    passthru."${type}" = artifact;
   }
