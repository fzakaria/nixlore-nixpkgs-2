From: "Ryan Rix" <ryan@whatthefuck.computer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] init python3Packages.vpype at 1.10.0
Date: Fri, 24 Jun 2022 23:39:27 +0000
Message-ID: <178901.patch.86c135637390@nixpkgs.nixlore.dev>
In-Reply-To: <178901@nixpkgs.nixlore.dev>
References: <178901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178901/commits/86c135637390841c389c2176e59ffdef8f853b14
X-GitHub-Login: rrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/vpype/default.nix          | 63 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/vpype/default.nix

diff --git a/pkgs/development/python-modules/vpype/default.nix b/pkgs/development/python-modules/vpype/default.nix
new file mode 100644
index 000000000000..31da726db2f3
--- /dev/null
+++ b/pkgs/development/python-modules/vpype/default.nix
@@ -0,0 +1,63 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+
+, asteval
+, cachetools
+, click
+, multiprocess
+, numpy
+, pnoise
+, scipy
+, setuptools
+, shapely
+, svgelements
+, svgwrite
+, tomli
+
+# gui dependencies
+, glcontext
+, matplotlib
+, moderngl
+, pillow
+, pyside2
+
+, poetry-core
+}:
+
+buildPythonPackage rec {
+  pname = "vpype";
+  version = "1.10.0";
+
+  src = fetchFromGitHub {
+    # https://github.com/abey79/vpype
+    owner = "abey79";
+    repo = "vpype";
+    rev = version;
+    sha256 = "sha256-eecLBUVH4TCqaMPNvoMB7E6VNTtBLeoEcDsFEliv1Ig=";
+  };
+
+  format = "pyproject";
+
+  propagatedBuildInputs = [
+    cachetools click multiprocess numpy pnoise shapely scipy setuptools
+    svgelements svgwrite tomli asteval
+
+    matplotlib glcontext moderngl pillow pyside2 
+
+    poetry-core
+  ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml --replace 'pnoise = "^0.1.0"' 'pnoise = "^0.2.0"'
+    substituteInPlace pyproject.toml --replace 'setuptools = "^51.0.0"' 'setuptools = "^61.0.0"'
+  '';
+
+  meta = with lib; {
+    description = "The Swiss Army knife of vector graphics for pen plotters";
+    homepage = "https://github.com/abey79/vpype/";
+    platforms = platforms.unix;
+    maintainers = with maintainers; [rrix];
+    license = with licenses; [ mit ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 68277dd6be7a..8ea4d0a3caf3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11099,6 +11099,8 @@ in {
 
   vpk = callPackage ../development/python-modules/vpk { };
 
+  vpype = callPackage ../development/python-modules/vpype { };
+
   vqgan-jax = callPackage ../development/python-modules/vqgan-jax { };
 
   vsts = callPackage ../development/python-modules/vsts { };
