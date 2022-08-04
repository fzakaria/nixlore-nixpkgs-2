From: "Ivar Scholten" <ivar.scholten@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wrapJavaJar: init
Date: Thu, 04 Aug 2022 18:32:57 +0000
Message-ID: <185147.patch.eca7f5a1dc2e@nixpkgs.nixlore.dev>
In-Reply-To: <185147@nixpkgs.nixlore.dev>
References: <185147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185147/commits/eca7f5a1dc2ec75ab6ca68e0f1b770cc61b9b59e
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a function to automatically wrap java jars,
as I noticed a lot of packages do it manually as of now.
---
 doc/languages-frameworks/java.section.md | 18 ++++++++++++++++-
 pkgs/build-support/java/wrap-jar.nix     | 25 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 3 files changed, 44 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/build-support/java/wrap-jar.nix

diff --git a/doc/languages-frameworks/java.section.md b/doc/languages-frameworks/java.section.md
index 371bdf6323fb..34ab56ff2e77 100644
--- a/doc/languages-frameworks/java.section.md
+++ b/doc/languages-frameworks/java.section.md
@@ -36,7 +36,23 @@ Private JARs should be installed in a location like
 `$out/share/package-name`.
 
 If your Java package provides a program, you need to generate a wrapper
-script to run it using a JRE. You can use `makeWrapper` for this:
+script to run it using a JRE. A function named `wrapJavaJar` can be used
+to do this automatically. Any attributes given will be passed to
+`mkDerivation`. It also accepts the following optional attributes:
+
+* `javaExecutable`. This refers to the path of the java executable to
+create the wrapper with. By default, `${jre}/bin/java` is used.
+* `makeWrapperArgs`. Pass extra flags to `makeWrapper`.
+
+```nix
+wrapJavaJar {
+  name = "foo";
+  src = fetchurl { ... };
+}
+```
+
+This will copy `src` to `share/java/foo.jar`, and a wrapper to it will
+be created at `bin/foo`. You can also use `makeWrapper` to do it manually:
 
 ```nix
 nativeBuildInputs = [ makeWrapper ];
diff --git a/pkgs/build-support/java/wrap-jar.nix b/pkgs/build-support/java/wrap-jar.nix
new file mode 100644
index 000000000000..85c55996873f
--- /dev/null
+++ b/pkgs/build-support/java/wrap-jar.nix
@@ -0,0 +1,25 @@
+{ lib
+, runCommandLocal
+, makeWrapper
+, jre
+}:
+
+{ pname ? name # Default to eachother to allow either
+, name ? pname
+, src
+, javaExecutable ? "${jre}/bin/java"
+, ...
+} @ inputs:
+
+runCommandLocal name ({
+  nativeBuildInputs = inputs.nativeBuildInputs or [ ] ++ [ makeWrapper ];
+  meta = {
+    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
+  } // inputs.meta or { };
+} // builtins.removeAttrs inputs [ "nativeBuildInputs" "meta" ]) ''
+  mkdir -p $out/{bin,share/java}
+  cp $src $out/share/java/$name.jar
+  makeWrapper ${javaExecutable} $out/bin/$name \
+    ''${makeWrapperArgs[@]-} \
+    --add-flags "-jar $out/share/java/$name.jar"
+''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 78edf0498d3b..0e133ba10d94 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -975,6 +975,8 @@ with pkgs;
 
   wrapGAppsNoGuiHook = wrapGAppsHook.override { isGraphical = false; };
 
+  wrapJavaJar = callPackage ../build-support/java/wrap-jar.nix { };
+
   separateDebugInfo = makeSetupHook { } ../build-support/setup-hooks/separate-debug-info.sh;
 
   setupDebugInfoDirs = makeSetupHook { } ../build-support/setup-hooks/setup-debug-info-dirs.sh;
