From: "Lorenz Leutgeb" <lorenz@leutgeb.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradle: Support Toolchains
Date: Fri, 19 Nov 2021 11:24:29 +0000
Message-ID: <146614.patch.eb26baabbbe3@nixpkgs.nixlore.dev>
In-Reply-To: <146614@nixpkgs.nixlore.dev>
References: <146614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146614/commits/eb26baabbbe3609724a1052a8d3f51f457a733c3
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/gradle/default.nix       | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index 443e91325af1..f8de91700a5f 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchurl, unzip, jdk, java ? jdk, makeWrapper }:
 
 rec {
-  gradleGen = { version, nativeVersion, sha256 }: stdenv.mkDerivation {
+  gradleGen = { version, nativeVersion, sha256, toolchains ? { } }: stdenv.mkDerivation {
     pname = "gradle";
     inherit version;
 
@@ -15,15 +15,22 @@ rec {
     nativeBuildInputs = [ makeWrapper unzip ];
     buildInputs = [ java ];
 
-    installPhase = ''
+    # NOTE: For more information on toolchains, see https://docs.gradle.org/current/userguide/toolchains.html
+    installPhase = let toolchain = with builtins; rec {
+      var = x: "GRADLE_TOOLCHAIN_${lib.toUpper x}";
+      vars = map var (attrNames toolchains);
+      have = 0 == length vars;
+      setVars = if have then "" else "\n" + mapAttrs (name: value: ("--set ${var name} ${value} \\\n")) toolchains;
+      property = if have then "" else " -Porg.gradle.java.installations.fromEnv=${concatStringsSep "," vars}";
+    }; in ''
       mkdir -pv $out/lib/gradle/
       cp -rv lib/ $out/lib/gradle/
 
       gradle_launcher_jar=$(echo $out/lib/gradle/lib/gradle-launcher-*.jar)
       test -f $gradle_launcher_jar
       makeWrapper ${java}/bin/java $out/bin/gradle \
-        --set JAVA_HOME ${java} \
-        --add-flags "-classpath $gradle_launcher_jar org.gradle.launcher.GradleMain"
+        --set JAVA_HOME ${java} \${toolchain.setVars}
+        --add-flags "-classpath $gradle_launcher_jar org.gradle.launcher.GradleMain${toolchain.property}"
     '';
 
     fixupPhase = if (!stdenv.isLinux) then ":" else
