From: =?utf-8?q?fn_=E2=8C=83_=E2=8C=A5?= <70830482+FnControlOption@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: install SVG icon
Date: Sun, 07 Aug 2022 16:44:49 +0000
Message-ID: <185572.patch.b5da87b45542@nixpkgs.nixlore.dev>
In-Reply-To: <185572@nixpkgs.nixlore.dev>
References: <185572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185572/commits/b5da87b45542edbc0ca0cace330c081931a6f91e
X-GitHub-Login: FnControlOption
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/generic.nix |  4 ++--
 pkgs/applications/editors/vscode/vscode.nix  | 11 ++++++++++-
 2 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index b4731b5701c9..2a4339d6407a 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -11,7 +11,7 @@
 , nodePackages, bash
 
 # Attributes inherit from specific versions
-, version, src, meta, sourceRoot
+, version, src, meta, sourceRoot, postInstall
 , executableName, longName, shortName, pname, updateScript
 # sourceExecutableName is the name of the binary in the source archive, over
 # which we have no control
@@ -135,7 +135,7 @@ let
       chmod +x resources/app/node_modules/@vscode/ripgrep/bin/rg
     '';
 
-    inherit meta;
+    inherit postInstall meta;
   };
 
   # Vscode and variants allow for users to download and use extensions
diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
index 210761a5c4da..67fc8ea6f508 100644
--- a/pkgs/applications/editors/vscode/vscode.nix
+++ b/pkgs/applications/editors/vscode/vscode.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, callPackage, fetchurl, isInsiders ? false }:
+{ stdenv, lib, callPackage, fetchurl, fetchzip, isInsiders ? false }:
 
 let
   inherit (stdenv.hostPlatform) system;
@@ -21,6 +21,11 @@ let
     aarch64-darwin = "1zhvbn6kmp99a5p0299256fm08y67rfzz03zygif7y20zrmr27ka";
     armv7l-linux = "0jn2li0j1cmk5m61ha6m4lskc80q1j7mfmgidc3x9x9yiv6yacr7";
   }.${system} or throwSystem;
+
+  icons = fetchzip {
+    url = "https://vscodeassets.azureedge.net/public/visual-studio-code-icons.zip";
+    sha256 = "sha256-ePUcc/ePGJeMw1U3LVuPDx0XDgb4PIkfCJM3zSO9gsk=";
+  };
 in
   callPackage ./generic.nix rec {
     # Please backport all compatible updates to the stable release.
@@ -42,6 +47,10 @@ in
 
     updateScript = ./update-vscode.sh;
 
+    postInstall = lib.optionalString (!stdenv.isDarwin && !isInsiders) ''
+      install -Dm644 ${icons}/vscode.svg $out/share/icons/hicolor/scalable/apps/code.svg
+    '';
+
     meta = with lib; {
       description = ''
         Open source source code editor developed by Microsoft for Windows,
