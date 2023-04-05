From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] flann: specify and test meta.pkgConfigModules
Date: Wed, 05 Apr 2023 12:45:41 +0000
Message-ID: <224817.patch.f3ff14e17b42@nixpkgs.nixlore.dev>
In-Reply-To: <224817@nixpkgs.nixlore.dev>
References: <224817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224817/commits/f3ff14e17b425a4e9ff92371c33c6c83aba37953
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flann/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/fl/flann/package.nix b/pkgs/by-name/fl/flann/package.nix
index 1114f43e8f5e..691a72e1b5ee 100644
--- a/pkgs/by-name/fl/flann/package.nix
+++ b/pkgs/by-name/fl/flann/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  testers,
   cmake,
   fetchFromGitHub,
   fetchpatch,
@@ -59,9 +60,14 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs =
     lib.optional enablePython python3 ++ lib.optional stdenv.cc.isClang llvmPackages.openmp;
 
+  passthru.tests = {
+    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  };
+
   meta = {
     homepage = "https://github.com/flann-lib/flann";
     license = lib.licenses.bsd3;
+    pkgConfigModules = [ "flann" ];
     description = "Fast approximate nearest neighbor searches in high dimensional spaces";
     maintainers = with lib.maintainers; [ tmarkus ];
     platforms = with lib.platforms; linux ++ darwin;
