From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/64] treewide: fix misspellings of "bootstrap"
Date: Thu, 12 May 2022 06:17:41 +0000
Message-ID: <172663.patch.bb1222b6f67f@nixpkgs.nixlore.dev>
In-Reply-To: <172663@nixpkgs.nixlore.dev>
References: <172663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172663/commits/bb1222b6f67f6ad4d67c0a94dbfc5ed75af78643
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-tables2/default.nix | 2 +-
 pkgs/tools/package-management/akku/default.nix             | 2 +-
 pkgs/top-level/all-packages.nix                            | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/django-tables2/default.nix b/pkgs/development/python-modules/django-tables2/default.nix
index 41637e7472ca..a5bbe80d6321 100644
--- a/pkgs/development/python-modules/django-tables2/default.nix
+++ b/pkgs/development/python-modules/django-tables2/default.nix
@@ -29,7 +29,7 @@ buildPythonPackage rec {
     # Requested setting DJANGO_TABLES2_TEMPLATE, but settings are not configured.
   ];
 
-  doCheck = false; # needs django-boostrap{3,4} packages
+  doCheck = false; # needs django-bootstrap{3,4} packages
 
   # Leave this in! Discovering how to run tests is annoying in Django apps
   checkPhase = ''
diff --git a/pkgs/tools/package-management/akku/default.nix b/pkgs/tools/package-management/akku/default.nix
index e1baf2e0b1eb..f188a7a85918 100644
--- a/pkgs/tools/package-management/akku/default.nix
+++ b/pkgs/tools/package-management/akku/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ guile ];
 
-  # Use a dummy package index to boostrap Akku
+  # Use a dummy package index to bootstrap Akku
   preBuild = ''
     touch bootstrap.db
   '';
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 70dd23a5118d..831530593208 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1717,7 +1717,7 @@ with pkgs;
   appimage-run = callPackage ../tools/package-management/appimage-run { };
   appimage-run-tests = callPackage ../tools/package-management/appimage-run/test.nix {
     appimage-run = appimage-run.override {
-      appimage-run-tests = null; /* break boostrap cycle for passthru.tests */
+      appimage-run-tests = null; /* break bootstrap cycle for passthru.tests */
     };
   };
 
