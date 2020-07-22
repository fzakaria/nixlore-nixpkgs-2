From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dicom2nifti: unbreak by adding missing `packaging` dependency
Date: Wed, 22 Jul 2020 23:59:00 +0000
Message-ID: <93683.patch.514586c2ae58@nixpkgs.nixlore.dev>
In-Reply-To: <93683@nixpkgs.nixlore.dev>
References: <93683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93683/commits/514586c2ae583a4abe4638a59303127f16c670b0
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dicom2nifti/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dicom2nifti/default.nix b/pkgs/development/python-modules/dicom2nifti/default.nix
index abc07346efd3..702e4684aa0f 100644
--- a/pkgs/development/python-modules/dicom2nifti/default.nix
+++ b/pkgs/development/python-modules/dicom2nifti/default.nix
@@ -6,6 +6,7 @@
 , nose
 , nibabel
 , numpy
+, packaging
 , pydicom
 , scipy
 }:
@@ -23,7 +24,7 @@ buildPythonPackage rec {
     sha256 = "1qi2map6f4pa1l8wsif7ff7rhja6ynrjlm7w306dzvi9l25mia34";
   };
 
-  propagatedBuildInputs = [ gdcm nibabel numpy pydicom scipy ];
+  propagatedBuildInputs = [ gdcm nibabel numpy packaging pydicom scipy ];
 
   checkInputs = [ nose gdcm ];
   checkPhase = "nosetests tests";
