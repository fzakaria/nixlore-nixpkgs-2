From: "Michael Adler" <therisen06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.shtab: init at 1.4.2
Date: Thu, 11 Nov 2021 12:48:20 +0000
Message-ID: <145481.patch.f1ade1ed8e47@nixpkgs.nixlore.dev>
In-Reply-To: <145481@nixpkgs.nixlore.dev>
References: <145481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145481/commits/f1ade1ed8e47955e91b71c4bd9a2eb60b754cace
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/shtab/default.nix          | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/shtab/default.nix

diff --git a/pkgs/development/python-modules/shtab/default.nix b/pkgs/development/python-modules/shtab/default.nix
new file mode 100644
index 000000000000..d038167ff18a
--- /dev/null
+++ b/pkgs/development/python-modules/shtab/default.nix
@@ -0,0 +1,44 @@
+{ lib
+, stdenv
+, buildPythonPackage
+, pythonOlder
+, fetchPypi
+, bashInteractive
+, pytestCheckHook
+, setuptools-scm
+}:
+
+buildPythonPackage rec {
+  pname = "shtab";
+  version = "1.4.2";
+  disabled = pythonOlder "3.5";
+
+  src = fetchPypi {
+    pname = "shtab";
+    inherit version;
+    sha256 = "sha256-oR8pa/FJ3ywcx4GUHkhRkSmK0bdF3BHQHLImxVWv98s=";
+  };
+
+  buildInputs = [ setuptools-scm ];
+
+  checkInputs = [ bashInteractive pytestCheckHook ];
+  pythonImportsCheck = [ "shtab" ];
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "use_scm_version=True" "version='${version}'"
+
+    substituteInPlace setup.cfg \
+      --replace "--cov=shtab" "" \
+      --replace "--cov-report=term-missing" "" \
+      --replace "--cov-report=xml" "" \
+      --replace "timeout = 5" ""
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/iterative/shtab";
+    description = "Automagic shell tab completion for Python CLI applications";
+    maintainers = with maintainers; [ michaeladler ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 771fc6572bf1..084c46c5a476 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8677,6 +8677,8 @@ in {
 
   showit = callPackage ../development/python-modules/showit { };
 
+  shtab = callPackage ../development/python-modules/shtab { };
+
   shutilwhich = callPackage ../development/python-modules/shutilwhich { };
 
   sievelib = callPackage ../development/python-modules/sievelib { };
