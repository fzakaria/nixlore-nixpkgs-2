From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nab: 0.0.22 -> 0.0.30
Date: Tue, 27 Oct 2026 21:43:18 +0000
Message-ID: <579807.patch.426df9273178@nixpkgs.nixlore.dev>
In-Reply-To: <579807@nixpkgs.nixlore.dev>
References: <579807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579807/commits/426df9273178ee470170442d52178eb25e7300bd
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/notatallshaw/nab/compare/v0.0.22...v0.0.30

Release notes:
* https://github.com/notatallshaw/nab/releases/tag/v0.0.22
* https://github.com/notatallshaw/nab/releases/tag/v0.0.23
* https://github.com/notatallshaw/nab/releases/tag/v0.0.24
* https://github.com/notatallshaw/nab/releases/tag/v0.0.25
* https://github.com/notatallshaw/nab/releases/tag/v0.0.26
* https://github.com/notatallshaw/nab/releases/tag/v0.0.27
* https://github.com/notatallshaw/nab/releases/tag/v0.0.28
* https://github.com/notatallshaw/nab/releases/tag/v0.0.29
* https://github.com/notatallshaw/nab/releases/tag/v0.0.30
---
 .../python-modules/nab-markersets/default.nix      |  2 ++
 pkgs/development/python-modules/nab/default.nix    | 14 ++++++++++++--
 2 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nab-markersets/default.nix b/pkgs/development/python-modules/nab-markersets/default.nix
index c8e04883dd40..5cafd6e6f0e0 100644
--- a/pkgs/development/python-modules/nab-markersets/default.nix
+++ b/pkgs/development/python-modules/nab-markersets/default.nix
@@ -2,6 +2,7 @@
   buildPythonPackage,
   hatchling,
   nab,
+  nab-resolver,
   packaging,
 }:
 
@@ -15,6 +16,7 @@ buildPythonPackage (finalAttrs: {
   build-system = [ hatchling ];
 
   dependencies = [
+    nab-resolver
     packaging
   ];
 
diff --git a/pkgs/development/python-modules/nab/default.nix b/pkgs/development/python-modules/nab/default.nix
index c65242138989..6cb8c8b43451 100644
--- a/pkgs/development/python-modules/nab/default.nix
+++ b/pkgs/development/python-modules/nab/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   gitMinimal,
   hatchling,
   hypothesis,
@@ -22,16 +23,25 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nab";
-  version = "0.0.22";
+  version = "0.0.30";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "notatallshaw";
     repo = "nab";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-72epflsXDGc+lmnYc+QE0UqCCP/2gsl4BCzdG6ktrs4=";
+    hash = "sha256-jkApKpe0lbETIQHlr6YG/psrTHb0VC3oOP2sD1eeIsM=";
   };
 
+  patches = [
+    # Inspect build test environments without inheriting PYTHONPATH
+    # Remove with next release.
+    (fetchpatch {
+      url = "https://github.com/notatallshaw/nab/commit/c453142eb8ae703df8169e7cbd3c483d01ca87ab.patch?full_index=1";
+      hash = "sha256-iw8tpfc+/Ts6Eb/DGWp5SgIGZ8K3ZQqSHisHfeUbdco=";
+    })
+  ];
+
   __darwinAllowLocalNetworking = true;
 
   build-system = [ hatchling ];
