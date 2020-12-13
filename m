From: "taku0" <mxxouy6x3m_github@tatapa.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adoptopenjdk-bin, zulu8, zulu, graalvm8-ce, graalvm11-ce: remove demo, sample, and broken man pages
Date: Sun, 13 Dec 2020 07:44:33 +0000
Message-ID: <106806.patch.29cb3eb7b7c5@nixpkgs.nixlore.dev>
In-Reply-To: <106806@nixpkgs.nixlore.dev>
References: <106806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106806/commits/29cb3eb7b7c5d5e1828a9b0e2f65767fca30235d
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: #106716.

Note that AdoptOpenJDK doesn't have demo.
---
 .../compilers/adoptopenjdk-bin/jdk-darwin-base.nix     |  4 ++--
 .../compilers/adoptopenjdk-bin/jdk-linux-base.nix      |  2 +-
 .../compilers/graalvm/community-edition.nix            |  4 ++++
 pkgs/development/compilers/zulu/8.nix                  | 10 ++++++++++
 pkgs/development/compilers/zulu/default.nix            |  5 +++++
 5 files changed, 22 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/adoptopenjdk-bin/jdk-darwin-base.nix b/pkgs/development/compilers/adoptopenjdk-bin/jdk-darwin-base.nix
index 262e52c25217..8d1a72bcd0f1 100644
--- a/pkgs/development/compilers/adoptopenjdk-bin/jdk-darwin-base.nix
+++ b/pkgs/development/compilers/adoptopenjdk-bin/jdk-darwin-base.nix
@@ -23,10 +23,10 @@ let cpuName = stdenv.hostPlatform.parsed.cpu.name;
 
     mv $sourceRoot $out
 
-    rm -rf $out/Home/demo
+    rm -rf $out/Contents/Home/sample
 
     # Remove some broken manpages.
-    rm -rf $out/Home/man/ja*
+    rm -rf $out/Contents/Home/man/ja*
 
     ln -s $out/Contents/Home/* $out/
 
diff --git a/pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix b/pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix
index a433a2f13215..98bf0b31c702 100644
--- a/pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix
+++ b/pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix
@@ -65,7 +65,7 @@ let result = stdenv.mkDerivation rec {
 
     mv $sourceRoot $out
 
-    rm -rf $out/demo
+    rm -rf $out/sample
 
     # Remove some broken manpages.
     rm -rf $out/man/ja*
diff --git a/pkgs/development/compilers/graalvm/community-edition.nix b/pkgs/development/compilers/graalvm/community-edition.nix
index 3a8fca2c1a05..6006c53b5ad1 100644
--- a/pkgs/development/compilers/graalvm/community-edition.nix
+++ b/pkgs/development/compilers/graalvm/community-edition.nix
@@ -163,6 +163,10 @@ let
 
             # allow using external truffle-api.jar and languages not included in the distrubution
             rm $out/jre/lib/jvmci/parentClassLoader.classpath
+
+            rm -rf $out/sample
+            # Remove some broken manpages.
+            rm -rf $out/man/ja*
           '';
           "11-linux-amd64" = ''
             # BUG workaround http://mail.openjdk.java.net/pipermail/graal-dev/2017-December/005141.html
diff --git a/pkgs/development/compilers/zulu/8.nix b/pkgs/development/compilers/zulu/8.nix
index 591f10b3be9d..04aa0362bffa 100644
--- a/pkgs/development/compilers/zulu/8.nix
+++ b/pkgs/development/compilers/zulu/8.nix
@@ -70,6 +70,12 @@ in stdenv.mkDerivation {
     mkdir -p $out
     cp -r ./* "$out/"
 
+    rm -rf $out/demo
+    rm -rf $out/sample
+
+    # Remove some broken manpages.
+    rm -rf $out/man/ja*
+
     mkdir -p $out/nix-support
     printWords ${setJavaClassPath} > $out/nix-support/propagated-build-inputs
 
@@ -91,6 +97,10 @@ in stdenv.mkDerivation {
       patchelf --add-needed libfontconfig.so {} \;
   '';
 
+  postFixup = stdenv.lib.optional stdenv.isDarwin ''
+    ln -sf $out/zulu-*.jdk/Contents/Home/man $out/share/man
+  '';
+
   passthru = {
     home = zulu;
   };
diff --git a/pkgs/development/compilers/zulu/default.nix b/pkgs/development/compilers/zulu/default.nix
index cd1181877488..b4b6cc03e0db 100644
--- a/pkgs/development/compilers/zulu/default.nix
+++ b/pkgs/development/compilers/zulu/default.nix
@@ -72,6 +72,11 @@ in stdenv.mkDerivation {
     mkdir -p $out
     cp -r ./* "$out/"
 
+    rm -rf $out/demo
+
+    # Remove some broken manpages.
+    rm -rf $out/man/ja*
+
     mkdir -p $out/nix-support
     printWords ${setJavaClassPath} > $out/nix-support/propagated-build-inputs
 
