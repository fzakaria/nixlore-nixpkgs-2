From: "Shamrock Lee" <44064051+ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lossless-cut: Wrapper the executable script
Date: Sat, 27 Jun 2020 18:47:58 +0000
Message-ID: <91683.patch.30c67b348986@nixpkgs.nixlore.dev>
In-Reply-To: <91683@nixpkgs.nixlore.dev>
References: <91683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91683/commits/30c67b3489861038758b500ead74c012ca5ec316
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a wrapper that use electron
to execute the app
---
 .../video/lossless-cut/default.nix            | 34 ++++++++++++++++---
 1 file changed, 30 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/video/lossless-cut/default.nix b/pkgs/applications/video/lossless-cut/default.nix
index da839a77ce5b..c8ddcbce66af 100644
--- a/pkgs/applications/video/lossless-cut/default.nix
+++ b/pkgs/applications/video/lossless-cut/default.nix
@@ -1,9 +1,15 @@
-{ stdenv, fetchFromGitHub, mkYarnPackage }:
-
-mkYarnPackage rec {
+{ stdenv
+, fetchFromGitHub
+, mkYarnPackage
+, makeWrapper
+, electron
+}:
+let
   name = "lossless-cut";
   version = "3.23.7";
-
+in
+mkYarnPackage {
+  inherit version;
   src = fetchFromGitHub {
     owner = "mifi";
     repo = name;
@@ -11,6 +17,26 @@ mkYarnPackage rec {
     sha256 = "14vfmidj0m11vd1asghmcxwj102c468n6wb4swagnjzrxqh22xa3";
   };
 
+  nativeBuildInputs = [ makeWrapper ];
+  runtimeDependencies = [ electron ];
+
+  installPhase = ''
+    # resources
+    electronFileDir=$out/libexec/lossless-cut
+    mkdir -p $electronFileDir
+    mv ./deps/lossless-cut $electronFileDir
+    mv ./node_modules $electronFileDir
+
+    # executable
+    mkdir -p $out/bin
+    makeWrapper "${electron}/bin/electron" "$out/bin/lossless-cut" --add-flags "$electronFileDir"
+  '';
+
+  # Doesn't need to generate the tarball
+  distPhase = ''
+    true
+  '';
+
   meta = with stdenv.lib; {
     description = "The swiss army knife of lossless video/audio editing";
     license = licenses.mit;
