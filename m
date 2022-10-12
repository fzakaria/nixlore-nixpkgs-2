From: =?utf-8?q?S=C3=A9bastien_Maret?= <sebastien.maret@univ-grenoble-alpes.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.astroquery: fix build
Date: Wed, 12 Oct 2022 15:09:34 +0000
Message-ID: <195673.patch.51c9acf26dec@nixpkgs.nixlore.dev>
In-Reply-To: <195673@nixpkgs.nixlore.dev>
References: <195673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195673/commits/51c9acf26dec754b5a89c52097b30900a31ab040
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/astroquery/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/astroquery/default.nix b/pkgs/development/python-modules/astroquery/default.nix
index 6c1d39a82b01..4dfcde70c55e 100644
--- a/pkgs/development/python-modules/astroquery/default.nix
+++ b/pkgs/development/python-modules/astroquery/default.nix
@@ -13,6 +13,7 @@
 , pytestCheckHook
 , pyvo
 , astropy-helpers
+, setuptools
 , isPy3k
 }:
 
@@ -37,7 +38,7 @@ buildPythonPackage rec {
     pyvo
   ];
 
-  nativeBuildInputs = [ astropy-helpers ];
+  nativeBuildInputs = [ astropy-helpers setuptools ];
 
   # Disable automatic update of the astropy-helper module
   postPatch = ''
