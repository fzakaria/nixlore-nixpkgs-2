From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.humanize: include generated translations
Date: Sun, 03 Jul 2022 22:36:31 +0000
Message-ID: <180056.patch.228c2d6c1c3e@nixpkgs.nixlore.dev>
In-Reply-To: <180056@nixpkgs.nixlore.dev>
References: <180056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180056/commits/228c2d6c1c3e7f76a630ba1c7fb69d09c3227c27
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, localization doesn't work and only english is available.
---
 pkgs/development/python-modules/humanize/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/humanize/default.nix b/pkgs/development/python-modules/humanize/default.nix
index 37adab72168e..4bbec306cc71 100644
--- a/pkgs/development/python-modules/humanize/default.nix
+++ b/pkgs/development/python-modules/humanize/default.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , fetchFromGitHub
 , freezegun
+, gettext
 , importlib-metadata
 , pytestCheckHook
 , pythonOlder
@@ -27,6 +28,7 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     setuptools-scm
+    gettext
   ];
 
   propagatedBuildInputs = [
@@ -35,6 +37,14 @@ buildPythonPackage rec {
     importlib-metadata
   ];
 
+  postBuild = ''
+    scripts/generate-translation-binaries.sh
+  '';
+
+  postInstall = ''
+    cp -r 'src/humanize/locale' "$out/lib/"*'/site-packages/humanize/'
+  '';
+
   checkInputs = [
     freezegun
     pytestCheckHook
