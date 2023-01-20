From: "Tobias Markus" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.pymeta3: init at 0.5.1
Date: Fri, 20 Jan 2023 21:39:00 +0000
Message-ID: <211829.patch.3f60b063420b@nixpkgs.nixlore.dev>
In-Reply-To: <211829@nixpkgs.nixlore.dev>
References: <211829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211829/commits/3f60b063420b04cf7f213ecbf1403dace4876907
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymeta3/default.nix        | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/pymeta3/default.nix

diff --git a/pkgs/development/python-modules/pymeta3/default.nix b/pkgs/development/python-modules/pymeta3/default.nix
new file mode 100644
index 000000000000..637288ef0815
--- /dev/null
+++ b/pkgs/development/python-modules/pymeta3/default.nix
@@ -0,0 +1,31 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, twisted
+}:
+
+buildPythonPackage rec {
+  pname = "pymeta3";
+  version = "0.5.1";
+  format = "setuptools";
+
+  src = fetchPypi {
+    pname = "PyMeta3";
+    inherit version;
+    hash = "sha256-GL2jJtmpu/WHv8DuC8loZJZNeLBnKIvPVdTZhoHQW8s=";
+  };
+
+  pythonImportsCheck = [ "pymeta" ];
+
+  checkInputs = [ twisted ];
+
+  # Tests broken on Python 3 (upstream bugs)
+  doCheck = false;
+
+  meta = with lib; {
+    description = "A Pattern-Matching Language Based on Python";
+    homepage = "https://github.com/wbond/pymeta3";
+    license = licenses.mit;
+    maintainers = with maintainers; [ tmarkus ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4fa3f73cc044..ae0255988122 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8555,6 +8555,8 @@ self: super: with self; {
 
   pyment = callPackage ../development/python-modules/pyment { };
 
+  pymeta3 = callPackage ../development/python-modules/pymeta3 { };
+
   pymetar = callPackage ../development/python-modules/pymetar { };
 
   pymeteireann = callPackage ../development/python-modules/pymeteireann { };
