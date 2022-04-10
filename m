From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] golint: disable broken tests, normalize version
Date: Sun, 10 Apr 2022 01:15:18 +0000
Message-ID: <168081.patch.16e2105e13df@nixpkgs.nixlore.dev>
In-Reply-To: <168081@nixpkgs.nixlore.dev>
References: <168081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168081/commits/16e2105e13df27b93cb7245e40c1898b07e43a10
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/golint/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/golint/default.nix b/pkgs/development/tools/golint/default.nix
index aa6ce6c7cda5..4a835067ac81 100644
--- a/pkgs/development/tools/golint/default.nix
+++ b/pkgs/development/tools/golint/default.nix
@@ -1,22 +1,27 @@
 { lib, buildGoModule, fetchgit }:
 
 buildGoModule rec {
-  pname = "lint";
-  version = "20201208-${lib.strings.substring 0 7 rev}";
-  rev = "83fdc39ff7b56453e3793356bcff3070b9b96445";
+  pname = "golint";
+  version = "unstable-2020-12-08";
 
   # we must allow references to the original `go` package, as golint uses
   # compiler go/build package to load the packages it's linting.
   allowGoReference = true;
 
   src = fetchgit {
-    inherit rev;
     url = "https://go.googlesource.com/lint";
+    rev = "83fdc39ff7b56453e3793356bcff3070b9b96445";
     sha256 = "sha256-g4Z9PREOxGoN7n/XhutawsITBznJlbz6StXeDYvOQ1c=";
   };
 
   vendorSha256 = "sha256-dPadFoymYu2Uw2AXZfbaBfxsN8IWMuK1TrcknHco3Bo=";
 
+  # tests no longer work:
+  # found packages pkg (4.go) and foo (blank-import-lib.go) in /build/lint-6edffad/testdata
+  # testdata/errorf-custom.go:9:2: cannot find package "." in:
+  #         /build/lint-6edffad/vendor/github.com/pkg/errors
+  doCheck = false;
+
   meta = with lib; {
     homepage = "https://golang.org";
     description = "Linter for Go source code";
