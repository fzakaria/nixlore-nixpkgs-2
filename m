From: "Ankit Pandey" <anpandey@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] py3amf: init at 0.8.10
Date: Tue, 06 Sep 2022 03:27:42 +0000
Message-ID: <189950.patch.70b22cc113be@nixpkgs.nixlore.dev>
In-Reply-To: <189950@nixpkgs.nixlore.dev>
References: <189950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189950/commits/70b22cc113be7ae8f2db9d5eae4b2bd6a1962c47
X-GitHub-Login: anpandey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/py3amf/default.nix         | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/py3amf/default.nix

diff --git a/pkgs/development/python-modules/py3amf/default.nix b/pkgs/development/python-modules/py3amf/default.nix
new file mode 100644
index 000000000000..6aad59fbf352
--- /dev/null
+++ b/pkgs/development/python-modules/py3amf/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, isPy3k
+, defusedxml
+}:
+
+buildPythonPackage rec {
+  pname = "Py3AMF";
+  version = "0.8.10";
+  format = "setuptools";
+
+  disabled = !isPy3k;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-bawtNKCdr1NR5lTozcMCazVgpttJjBfNzIQyKzFJlSw=";
+  };
+
+  propagatedBuildInputs = [ defusedxml ];
+
+  meta = with lib; {
+    description = "AMF (Action Message Format) support for Python 3";
+    homepage = "https://github.com/StdCarrot/Py3AMF";
+    license = licenses.mit;
+    maintainers = with maintainers; [ anpandey ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5cd85cc2581b..414b3598ea54 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9998,6 +9998,8 @@ self: super: with self; {
 
   pyalgotrade = callPackage ../development/python-modules/pyalgotrade { };
 
+  py3amf = callPackage ../development/python-modules/py3amf { };
+
   pyamg = callPackage ../development/python-modules/pyamg { };
 
   pyaml = callPackage ../development/python-modules/pyaml { };
