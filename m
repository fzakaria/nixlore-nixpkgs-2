From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] python3Packages.auditwheel: init at 4.0.0
Date: Tue, 11 May 2021 17:07:13 +0000
Message-ID: <122607.patch.bdbbc13b2e93@nixpkgs.nixlore.dev>
In-Reply-To: <122607@nixpkgs.nixlore.dev>
References: <122607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122607/commits/bdbbc13b2e93a12107bea29e874cb3ac3a45fc89
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/auditwheel/default.nix     | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/auditwheel/default.nix

diff --git a/pkgs/development/python-modules/auditwheel/default.nix b/pkgs/development/python-modules/auditwheel/default.nix
new file mode 100644
index 000000000000..3fcbb189d283
--- /dev/null
+++ b/pkgs/development/python-modules/auditwheel/default.nix
@@ -0,0 +1,44 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pbr
+, pretend
+, pyelftools
+, pytest
+, pythonAtLeast
+}:
+
+buildPythonPackage rec {
+  pname = "auditwheel";
+  version = "4.0.0";
+
+  disabled = ! pythonAtLeast "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "03a079fe273f42336acdb5953ff5ce7578f93ca6a832b16c835fe337a1e2bd4a";
+  };
+
+  buildInputs = [
+    pbr
+  ];
+
+  propagatedBuildInputs = [
+    pyelftools
+  ];
+
+  checkInputs = [
+    pretend
+    pytest
+  ];
+
+  # integration tests require docker and networking
+  checkPhase = "pytest --ignore=tests/integration";
+
+  meta = with lib; {
+    description = "Cross-distribution Linux wheels";
+    homepage = https://github.com/pypa/auditwheel;
+    license = licenses.mit;
+    maintainers = with maintainers; [ davhau ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0d75625019bf..deefc30fccfd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -605,6 +605,8 @@ in {
 
   audiotools = callPackage ../development/python-modules/audiotools { };
 
+  auditwheel = callPackage ../development/python-modules/auditwheel { };
+
   augeas = callPackage ../development/python-modules/augeas {
     inherit (pkgs) augeas;
   };
