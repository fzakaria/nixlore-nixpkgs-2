From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nvd: reformat using `nixpkgs-fmt` and update minor things
Date: Thu, 17 Aug 2023 11:04:54 +0000
Message-ID: <249725.patch.fbedb8d6e013@nixpkgs.nixlore.dev>
In-Reply-To: <249725@nixpkgs.nixlore.dev>
References: <249725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249725/commits/fbedb8d6e01320d05173c708422f66f884e9911f
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nvd/default.nix | 27 ++++++++++++-------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/package-management/nvd/default.nix b/pkgs/tools/package-management/nvd/default.nix
index 0fcd5e9afbbb..8f33b4a5fbfa 100644
--- a/pkgs/tools/package-management/nvd/default.nix
+++ b/pkgs/tools/package-management/nvd/default.nix
@@ -1,4 +1,9 @@
-{ fetchFromGitLab, installShellFiles, lib, python3, stdenv }:
+{ fetchFromGitLab
+, installShellFiles
+, lib
+, python3
+, stdenv
+}:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nvd";
@@ -6,14 +11,18 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchFromGitLab {
     owner = "khumba";
-    repo = finalAttrs.pname;
+    repo = "nvd";
     rev = "refs/tags/v${finalAttrs.version}";
-    sha256 = "sha256:005nh24j01s0hd5j0g0qp67wpivpjwryxyyh6y44jijb4arrfrjf";
+    hash = "sha256-TmaXsyJLRkmIN9D77jOXd8fLj7kYPCBLg0AHIImAtgA=";
   };
 
-  buildInputs = [ python3 ];
+  buildInputs = [
+    python3
+  ];
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    installShellFiles
+  ];
 
   installPhase = ''
     runHook preInstall
@@ -22,12 +31,12 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Nix/NixOS package version diff tool";
     homepage = "https://gitlab.com/khumba/nvd";
-    license = licenses.asl20;
+    license = lib.licenses.asl20;
     mainProgram = "nvd";
-    maintainers = with maintainers; [ khumba ];
-    platforms = platforms.all;
+    maintainers = with lib.maintainers; [ khumba ];
+    platforms = lib.platforms.all;
   };
 })
