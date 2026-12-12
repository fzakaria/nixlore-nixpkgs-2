From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jrl-cmakemodules: fix typo in strictDeps, fix resulting failing build
Date: Sat, 12 Dec 2026 23:46:33 +0000
Message-ID: <601596.patch.d5b057857092@nixpkgs.nixlore.dev>
In-Reply-To: <601596@nixpkgs.nixlore.dev>
References: <601596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601596/commits/d5b0578570921c60b9f2901ff208d3d1d80dfbb4
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Ib1c742351134bde36d701bc35a57abae6a6a6964
---
 pkgs/by-name/jr/jrl-cmakemodules/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jr/jrl-cmakemodules/package.nix b/pkgs/by-name/jr/jrl-cmakemodules/package.nix
index d07bd03d6093..6e0cfa4cf864 100644
--- a/pkgs/by-name/jr/jrl-cmakemodules/package.nix
+++ b/pkgs/by-name/jr/jrl-cmakemodules/package.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "2.4.0";
 
   __structuredAttrs = true;
-  srictDeps = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "jrl-umi3218";
@@ -61,6 +61,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  nativeCheckInputs = [ python3Packages.pytest ];
+
   checkInputs = [
     catch2_3
     cppad
@@ -70,7 +72,6 @@ stdenv.mkDerivation (finalAttrs: {
     python3Packages.boost
     python3Packages.nanobind
     python3Packages.numpy
-    python3Packages.pytest
     simde
     suitesparse
   ]
