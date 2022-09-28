From: "Philipp Arras" <c@philipp-arras.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ehtim: init at 1.2.4
Date: Wed, 28 Sep 2022 00:00:57 +0000
Message-ID: <193259.patch.fd12c0545782@nixpkgs.nixlore.dev>
In-Reply-To: <193259@nixpkgs.nixlore.dev>
References: <193259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193259/commits/fd12c0545782b9ea11fac44beb3d0151a6a7c310
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ehtim/default.nix          | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/ehtim/default.nix

diff --git a/pkgs/development/python-modules/ehtim/default.nix b/pkgs/development/python-modules/ehtim/default.nix
new file mode 100644
index 000000000000..eb67016f4029
--- /dev/null
+++ b/pkgs/development/python-modules/ehtim/default.nix
@@ -0,0 +1,43 @@
+{ lib
+, stdenv
+, buildPythonPackage
+, fetchFromGitHub
+, numpy
+, scipy
+, astropy
+, matplotlib
+, ephem
+, h5py
+, pandas
+, requests
+, future
+}:
+
+buildPythonPackage rec {
+  pname = "ehtim";
+  version = "1.2.4";
+
+  src = fetchFromGitHub {
+    owner = "achael";
+    repo = "eht-imaging";
+    rev = "v${version}";
+    sha256 = "ZeacOUve1QHX4Ei61GHEMtbqyfOV7Cj9q7+sH/lQR+w=";
+  };
+
+  propagatedBuildInputs = [
+    numpy scipy astropy matplotlib ephem h5py pandas requests future
+  ];
+
+  doCheck = false;  # Tests require additional data
+  pythonImportsCheck = [ "ehtim" ];
+
+  meta = with lib; {
+    homepage = "https://achael.github.io/eht-imaging";
+    description = ''
+      Python modules for simulating and manipulating VLBI data and
+      producing images with regularized maximum likelihood methods
+    '';
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ parras ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c9f094990292..5ccba01642b4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2908,6 +2908,8 @@ in {
 
   eiswarnung = callPackage ../development/python-modules/eiswarnung { };
 
+  ehtim = callPackage ../development/python-modules/ehtim { };
+
   elgato = callPackage ../development/python-modules/elgato { };
 
   elkm1-lib = callPackage ../development/python-modules/elkm1-lib { };
