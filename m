From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hdf5plugin: init at 4.1.0
Date: Sat, 21 Jan 2023 00:32:05 +0000
Message-ID: <211851.patch.4d6d77ce36c1@nixpkgs.nixlore.dev>
In-Reply-To: <211851@nixpkgs.nixlore.dev>
References: <211851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211851/commits/4d6d77ce36c12679ae2a78c6b283c975f73ed28f
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hdf5plugin/default.nix     | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/hdf5plugin/default.nix

diff --git a/pkgs/development/python-modules/hdf5plugin/default.nix b/pkgs/development/python-modules/hdf5plugin/default.nix
new file mode 100644
index 000000000000..0716c65f2fb4
--- /dev/null
+++ b/pkgs/development/python-modules/hdf5plugin/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, h5py
+}:
+
+buildPythonPackage rec {
+  pname = "hdf5plugin";
+  version = "4.1.0";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "silx-kit";
+    repo = "hdf5plugin";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-fFR5t8jHOQc6eDNDhDcntibaveGAmI+j/dVte1tdcyk=";
+  };
+
+  propagatedBuildInputs = [
+    h5py
+  ];
+
+  checkPhase = ''
+    python test/test.py
+  '';
+  pythonImportsCheck = [
+    "hdf5plugin"
+  ];
+
+  preBuild = ''
+    mkdir src/hdf5plugin/plugins
+  '';
+
+  meta = with lib; {
+    description = "Additional compression filters for h5py";
+    longDescription = ''
+      hdf5plugin provides HDF5 compression filters and makes them usable from h5py.
+      Supported encodings: Blosc, Blosc2, BitShuffle, BZip2, FciDecomp, LZ4, SZ, SZ3, Zfp, ZStd
+    '';
+    homepage = "http://www.silx.org/doc/hdf5plugin/latest/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ bhipple ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7e1a758e4d4c..7c31e50feef8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4155,6 +4155,8 @@ self: super: with self; {
 
   hdate = callPackage ../development/python-modules/hdate { };
 
+  hdf5plugin = callPackage ../development/python-modules/hdf5plugin { };
+
   ha-ffmpeg = callPackage ../development/python-modules/ha-ffmpeg { };
 
   ha-philipsjs = callPackage ../development/python-modules/ha-philipsjs{ };
