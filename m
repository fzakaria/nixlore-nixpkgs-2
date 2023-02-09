From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] maintainers/team-list: create graalvm-ce team
Date: Thu, 09 Feb 2023 22:21:50 +0000
Message-ID: <215583.patch.0c7f039bad78@nixpkgs.nixlore.dev>
In-Reply-To: <215583@nixpkgs.nixlore.dev>
References: <215583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215583/commits/0c7f039bad78d09982ad242496a1ee4494a2bdc9
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix                           | 13 +++++++++++++
 .../graalvm/community-edition/buildGraalvm.nix      |  9 +--------
 .../community-edition/buildGraalvmProduct.nix       |  9 +--------
 3 files changed, 15 insertions(+), 16 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 49ddf1f10be8..4d338675c654 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -312,6 +312,19 @@ with lib.maintainers; {
     enableFeatureFreezePing = true;
   };
 
+  graalvm-ce = {
+    members = [
+      bandresen
+      hlolli
+      glittershark
+      babariviere
+      ericdallo
+      thiagokokada
+    ];
+    scope = "Maintain GraalVM Community Edition packages.";
+    shortName = "GraalVM-CE";
+  };
+
   haskell = {
     members = [
       cdepillabout
diff --git a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
index c5b289f6f21c..5debe942e8ae 100644
--- a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
@@ -141,14 +141,7 @@ let
       license = with licenses; [ upl gpl2Classpath bsd3 ];
       sourceProvenance = with sourceTypes; [ binaryNativeCode ];
       mainProgram = "java";
-      maintainers = with maintainers; [
-        bandresen
-        hlolli
-        glittershark
-        babariviere
-        ericdallo
-        thiagokokada
-      ];
+      maintainers = with maintainers; teams.graalvm-ce.members ++ [ ];
     } // meta);
   });
 in graalvmXXX-ce
diff --git a/pkgs/development/compilers/graalvm/community-edition/buildGraalvmProduct.nix b/pkgs/development/compilers/graalvm/community-edition/buildGraalvmProduct.nix
index 75a8e527b5ba..e4b55cc756b7 100644
--- a/pkgs/development/compilers/graalvm/community-edition/buildGraalvmProduct.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/buildGraalvmProduct.nix
@@ -68,13 +68,6 @@ stdenv.mkDerivation (args // {
     description = "High-Performance Polyglot VM (Product: ${product})";
     license = with licenses; [ upl gpl2Classpath bsd3 ];
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    maintainers = with maintainers; [
-      bandresen
-      hlolli
-      glittershark
-      babariviere
-      ericdallo
-      thiagokokada
-    ];
+    maintainers = with maintainers; teams.graalvm-ce.members ++ [ ];
   } // meta);
 })
