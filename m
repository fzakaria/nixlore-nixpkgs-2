From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] botamusique: pin pymumble at 1.6.1
Date: Tue, 09 May 2023 00:44:09 +0000
Message-ID: <230789.patch.c4befe01ca8d@nixpkgs.nixlore.dev>
In-Reply-To: <230789@nixpkgs.nixlore.dev>
References: <230789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230789/commits/c4befe01ca8d1aa595612aa79e029557fd4ec5d8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/218905263
---
 pkgs/tools/audio/botamusique/default.nix | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/audio/botamusique/default.nix b/pkgs/tools/audio/botamusique/default.nix
index c9bf6ed07cd5..38cacf5432fd 100644
--- a/pkgs/tools/audio/botamusique/default.nix
+++ b/pkgs/tools/audio/botamusique/default.nix
@@ -2,7 +2,7 @@
 , lib
 , stdenv
 , fetchFromGitHub
-, python3Packages
+, python3
 , ffmpeg
 , makeWrapper
 , nixosTests
@@ -37,8 +37,21 @@ let
     src = src + "/web";
   })).nodeDependencies;
 
+  python = python3.override {
+    packageOverrides = self: super: {
+      pymumble = super.pymumble.overridePythonAttrs (oldAttrs: rec {
+        version = "1.6.1";
+        src = fetchFromGitHub {
+          inherit (oldAttrs.src) owner repo;
+          rev = "refs/tags/${version}";
+          hash = "sha256-+sT5pqdm4A2rrUcUUmvsH+iazg80+/go0zM1vr9oeuE=";
+        };
+      });
+    };
+  };
+
   # Python needed to instantiate the html templates
-  buildPython = python3Packages.python.withPackages (ps: [ ps.jinja2 ]);
+  buildPython = python.withPackages (ps: [ ps.jinja2 ]);
 in
 stdenv.mkDerivation rec {
   pname = "botamusique";
@@ -70,10 +83,10 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     makeWrapper
     nodejs
-    python3Packages.wrapPython
+    python.pkgs.wrapPython
   ];
 
-  pythonPath = with python3Packages; [
+  pythonPath = with python.pkgs; [
     flask
     magic
     mutagen
