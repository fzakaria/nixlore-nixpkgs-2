From: "Enno Richter" <enno@nerdworks.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.fst-pso: init at 1.8.1
Date: Wed, 15 Feb 2023 06:19:51 +0000
Message-ID: <216442.patch.34f50cb7e5ff@nixpkgs.nixlore.dev>
In-Reply-To: <216442@nixpkgs.nixlore.dev>
References: <216442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216442/commits/34f50cb7e5ff78db91220be3383e8a7f66bf9870
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fst-pso/default.nix        | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/fst-pso/default.nix

diff --git a/pkgs/development/python-modules/fst-pso/default.nix b/pkgs/development/python-modules/fst-pso/default.nix
new file mode 100644
index 000000000000..43fbe0ea55f2
--- /dev/null
+++ b/pkgs/development/python-modules/fst-pso/default.nix
@@ -0,0 +1,36 @@
+{ buildPythonPackage
+, fetchPypi
+, lib
+, miniful
+, numpy
+}:
+
+buildPythonPackage rec {
+  pname = "fst-pso";
+  version = "1.8.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-s9FuwnsLTTazWzBq9AwAzQs05eCp4wpx7QJJDolUomo=";
+  };
+
+  postPatch = ''
+    2to3 --write --nobackups fstpso/surfaces.py
+  '';
+
+  propagatedBuildInputs = [
+    miniful
+    numpy
+  ];
+
+  # no tests
+  doCheck = false;
+  pythonImportsCheck = [ "fstpso" ];
+
+  meta = with lib; {
+    description = "A settings-free global optimization method based on PSO and fuzzy logic";
+    homepage = "https://github.com/aresio/fst-pso";
+    license = licenses.lgpl3;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8a5f0adbd0f7..962eefed514d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3632,6 +3632,8 @@ self: super: with self; {
 
   fsspec = callPackage ../development/python-modules/fsspec { };
 
+  fst-pso = callPackage ../development/python-modules/fst-pso { };
+
   ftfy = callPackage ../development/python-modules/ftfy { };
 
   ftputil = callPackage ../development/python-modules/ftputil { };
