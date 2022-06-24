From: "Ryan Rix" <ryan@whatthefuck.computer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] remove files which Poetry installs outside of the package
Date: Fri, 24 Jun 2022 23:39:34 +0000
Message-ID: <178901.patch.97a9e079d2bf@nixpkgs.nixlore.dev>
In-Reply-To: <178901@nixpkgs.nixlore.dev>
References: <178901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178901/commits/97a9e079d2bfdb0b7ebc0081b732e09c94e31b8c
X-GitHub-Login: rrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/vpype/default.nix   | 5 +++++
 pkgs/applications/graphics/vsketch/default.nix | 5 +++++
 2 files changed, 10 insertions(+)

diff --git a/pkgs/applications/graphics/vpype/default.nix b/pkgs/applications/graphics/vpype/default.nix
index 31da726db2f3..8d1111a2bb3b 100644
--- a/pkgs/applications/graphics/vpype/default.nix
+++ b/pkgs/applications/graphics/vpype/default.nix
@@ -53,6 +53,11 @@ buildPythonPackage rec {
     substituteInPlace pyproject.toml --replace 'setuptools = "^51.0.0"' 'setuptools = "^61.0.0"'
   '';
 
+  postInstall = ''
+    rm $out/lib/python*/site-packages/LICENSE
+    rm $out/lib/python*/site-packages/README.md
+  '';
+
   meta = with lib; {
     description = "The Swiss Army knife of vector graphics for pen plotters";
     homepage = "https://github.com/abey79/vpype/";
diff --git a/pkgs/applications/graphics/vsketch/default.nix b/pkgs/applications/graphics/vsketch/default.nix
index f615a833d1e2..479e7c72486a 100644
--- a/pkgs/applications/graphics/vsketch/default.nix
+++ b/pkgs/applications/graphics/vsketch/default.nix
@@ -51,6 +51,11 @@ buildPythonPackage rec {
     makeWrapperArgs+=("''${qtWrapperArgs[@]}")
   '';
 
+  postInstall = ''
+    rm $out/lib/python*/site-packages/LICENSE
+    rm $out/lib/python*/site-packages/README.md
+  '';
+
   meta = with lib; {
     description = "Plotter generative art environment";
     homepage = "https://github.com/abey79/vsketch/";
