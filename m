From: "Alexander Bakker" <ab@alexbakker.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] google-re2: init at 0.1.20210601
Date: Wed, 07 Oct 2020 09:55:19 +0000
Message-ID: <99938.patch.d0f2a2c7f5b0@nixpkgs.nixlore.dev>
In-Reply-To: <99938@nixpkgs.nixlore.dev>
References: <99938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99938/commits/d0f2a2c7f5b01c2469e2687db92353e6f7b5a369
X-GitHub-Login: alexbakker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-re2/default.nix     | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/google-re2/default.nix

diff --git a/pkgs/development/python-modules/google-re2/default.nix b/pkgs/development/python-modules/google-re2/default.nix
new file mode 100644
index 000000000000..1c3d63f817a1
--- /dev/null
+++ b/pkgs/development/python-modules/google-re2/default.nix
@@ -0,0 +1,23 @@
+{ lib, buildPythonPackage, pythonAtLeast, fetchPypi, pybind11, re2, six }:
+
+buildPythonPackage rec {
+  pname = "google-re2";
+  version = "0.1.20210601";
+  disabled = !pythonAtLeast "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1f1ql95f97ss8i0rn1c37kgi0qrf1nq9b3q8xbq9x3gwg7xgzi71";
+  };
+
+  propagatedBuildInputs = [
+    pybind11 re2 six
+  ];
+
+  meta = with lib; {
+    description = "RE2 Python bindings";
+    homepage    = "https://github.com/google/re2";
+    license     = licenses.bsd3;
+    maintainers = with maintainers; [ alexbakker ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0e284963befd..df3de8e2a262 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2937,6 +2937,8 @@ in {
 
   google-pasta = callPackage ../development/python-modules/google-pasta { };
 
+  google-re2 = callPackage ../development/python-modules/google-re2 { };
+
   google-resumable-media = callPackage ../development/python-modules/google-resumable-media { };
 
   googletrans = callPackage ../development/python-modules/googletrans { };
