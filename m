From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pyvista: init at 0.37.0
Date: Mon, 28 Nov 2022 01:51:00 +0000
Message-ID: <203386.patch.8e00e58c117b@nixpkgs.nixlore.dev>
In-Reply-To: <203386@nixpkgs.nixlore.dev>
References: <203386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203386/commits/8e00e58c117b08f3b31915e3aee0b9b71bb42ec7
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyvista/default.nix        | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyvista/default.nix

diff --git a/pkgs/development/python-modules/pyvista/default.nix b/pkgs/development/python-modules/pyvista/default.nix
new file mode 100644
index 000000000000..e2ceb1d776f2
--- /dev/null
+++ b/pkgs/development/python-modules/pyvista/default.nix
@@ -0,0 +1,41 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, imageio
+, numpy
+, pillow
+, pooch
+, scooby
+, vtk
+, unittestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "pyvista";
+  version = "0.37.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-02osbV9T9HOrapJBZpaTrO56UXk5Tcl1ldoUzB3iMUE=";
+  };
+
+  propagatedBuildInputs = [
+    imageio
+    numpy
+    pillow
+    pooch
+    scooby
+    vtk
+  ];
+
+  checkInputs = [
+    unittestCheckHook
+  ];
+
+  meta = with lib; {
+    homepage = "https://pyvista.org";
+    description = "Easier Pythonic interface to VTK";
+    license = licenses.mit;
+    maintainers = with maintainers; [ wegank ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7769da8f5e71..31bf4a5f2273 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9470,6 +9470,8 @@ self: super: with self; {
 
   pyvisa-py = callPackage ../development/python-modules/pyvisa-py { };
 
+  pyvista = callPackage ../development/python-modules/pyvista { };
+
   pyviz-comms = callPackage ../development/python-modules/pyviz-comms { };
 
   pyvizio = callPackage ../development/python-modules/pyvizio { };
