From: "Arthus" <arthus@gfz-potsdam.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pythonPackages.algopy: init at 0.5.7
Date: Fri, 30 Oct 2020 13:15:04 +0000
Message-ID: <102151.patch.39d78b67ecad@nixpkgs.nixlore.dev>
In-Reply-To: <102151@nixpkgs.nixlore.dev>
References: <102151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102151/commits/39d78b67ecade75f191c2ad23114cb8829410614
X-GitHub-Login: arthus701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/algopy/default.nix         | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/algopy/default.nix

diff --git a/pkgs/development/python-modules/algopy/default.nix b/pkgs/development/python-modules/algopy/default.nix
new file mode 100644
index 000000000000..21209f359109
--- /dev/null
+++ b/pkgs/development/python-modules/algopy/default.nix
@@ -0,0 +1,37 @@
+{ buildPythonPackage
+, lib
+, fetchPypi
+, numpy
+, scipy
+, python
+, nose
+}:
+
+buildPythonPackage rec {
+  pname = "algopy";
+  version = "0.5.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    extension = "zip";
+    sha256 = "1pxphhajk6b6kd0ich6jfwrvjv3rw7vz7dswb2iqz1g3zivgcmb9";
+  };
+
+  checkInputs = [ python nose ];
+
+  propagatedBuildInputs = [ numpy scipy ];
+  # unittests fail, but still builds
+  # see https://github.com/b45ch1/algopy/issues/55
+  checkPhase = ''
+    python -c "import algopy; algopy.test()"
+  '';
+
+  pythonImportsCheck = [ "algopy" ];
+
+  meta = with lib; {
+    description = "Taylor Arithmetic Computation and Algorithmic Differentiation";
+    license = licenses.bsd2;
+    homepage = "https://pythonhosted.org/algopy/";
+    maintainers = with maintainers; [ arthus ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c93931fe0ab7..37bb0c6ab269 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -272,6 +272,8 @@ in {
 
   algebraic-data-types = callPackage ../development/python-modules/algebraic-data-types { };
 
+  algopy = callPackage ../development/python-modules/algopy { };
+
   allpairspy = callPackage ../development/python-modules/allpairspy { };
 
   alot = callPackage ../development/python-modules/alot { };
