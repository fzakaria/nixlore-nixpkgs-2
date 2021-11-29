From: "tilcreator" <tilcreator@tc-j.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vscodium: add useWayland option
Date: Mon, 29 Nov 2021 22:12:26 +0000
Message-ID: <147945.patch.913ad6c4a830@nixpkgs.nixlore.dev>
In-Reply-To: <147945@nixpkgs.nixlore.dev>
References: <147945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147945/commits/913ad6c4a830762c7433934324ce9204472026dd
X-GitHub-Login: TilCreator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/generic.nix  | 5 +++++
 pkgs/applications/editors/vscode/vscodium.nix | 4 ++--
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index 8924b669c4a8..f5cbb2b473b0 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -16,6 +16,8 @@
 # sourceExecutableName is the name of the binary in the source archive, over
 # which we have no control
 , sourceExecutableName ? executableName
+
+, useWayland ? false
 }:
 
 let
@@ -100,6 +102,9 @@ let
       # Override the previously determined VSCODE_PATH with the one we know to be correct
       sed -i "/ELECTRON=/iVSCODE_PATH='$out/lib/vscode'" "$out/bin/${executableName}"
       grep -q "VSCODE_PATH='$out/lib/vscode'" "$out/bin/${executableName}" # check if sed succeeded
+
+      substituteInPlace "$out/bin/${executableName}" \
+        --replace '"$ELECTRON" "$CLI"' '"$ELECTRON" "$CLI"${lib.optionalString useWayland " --enable-features=UseOzonePlatform --ozone-platform=wayland"}'
     '') + ''
       runHook postInstall
     '';
diff --git a/pkgs/applications/editors/vscode/vscodium.nix b/pkgs/applications/editors/vscode/vscodium.nix
index 75ac5f160eae..368b461b8bdc 100644
--- a/pkgs/applications/editors/vscode/vscodium.nix
+++ b/pkgs/applications/editors/vscode/vscodium.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, callPackage, fetchurl, nixosTests }:
+{ lib, stdenv, callPackage, fetchurl, nixosTests, useWayland ? false}:
 
 let
   inherit (stdenv.hostPlatform) system;
@@ -27,7 +27,7 @@ let
   }.${system};
 in
   callPackage ./generic.nix rec {
-    inherit sourceRoot;
+    inherit sourceRoot useWayland;
 
     # Please backport all compatible updates to the stable release.
     # This is important for the extension ecosystem.
