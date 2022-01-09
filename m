From: "Robert T. McGibbon" <rmcgibbo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.h5py: avoid pinning mpi4py so strictly
Date: Sun, 09 Jan 2022 22:43:10 +0000
Message-ID: <154197.patch.0432f985ad08@nixpkgs.nixlore.dev>
In-Reply-To: <154197@nixpkgs.nixlore.dev>
References: <154197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154197/commits/0432f985ad08cc12395def5391d3549cc8bf84fa
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/h5py/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/h5py/default.nix b/pkgs/development/python-modules/h5py/default.nix
index 701b8f78f83b..41382e2d3314 100644
--- a/pkgs/development/python-modules/h5py/default.nix
+++ b/pkgs/development/python-modules/h5py/default.nix
@@ -17,10 +17,12 @@ in buildPythonPackage rec {
     sha256 = "8752d2814a92aba4e2b2a5922d2782d0029102d99caaf3c201a566bc0b40db29";
   };
 
-  # avoid strict pinning of numpy
+  # avoid strict pinning of numpy and h5py
   postPatch = ''
     substituteInPlace setup.py \
       --replace "numpy ==" "numpy >="
+    substituteInPlace setup.py \
+      --replace 'mpi4py =='  'mpi4py >='
   '';
 
   HDF5_DIR = "${hdf5}";
