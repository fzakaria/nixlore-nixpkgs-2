From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.genson: init at 1.2.2
Date: Wed, 14 Jun 2023 15:13:33 +0000
Message-ID: <237775.patch.3ef8e0756529@nixpkgs.nixlore.dev>
In-Reply-To: <237775@nixpkgs.nixlore.dev>
References: <237775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237775/commits/3ef8e0756529f0494f76ff0a2bc1eaa2676c990f
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/genson/default.nix         | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/genson/default.nix

diff --git a/pkgs/development/python-modules/genson/default.nix b/pkgs/development/python-modules/genson/default.nix
new file mode 100644
index 000000000000..673381c84f34
--- /dev/null
+++ b/pkgs/development/python-modules/genson/default.nix
@@ -0,0 +1,43 @@
+{ lib
+, buildPythonPackage
+, pythonOlder
+, fetchFromGitHub
+, unittestCheckHook
+, setuptools
+, jsonschema
+}:
+
+buildPythonPackage rec {
+  pname = "genson";
+  version = "1.2.2";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.7";
+
+  # The Pypi tarball doesn't contain some test data
+  src = fetchFromGitHub {
+    owner = "wolverdude";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-3RaGY/F//Zt3aOH5ZO+jvRc6vn0+yT14MTYg6yCzO3w=";
+  };
+
+  # patches = [ ./fix-test-bin.patch ];
+  postPatch = ''
+    substituteInPlace test/test_bin.py \
+      --replace "BIN_PATH = " "BIN_PATH = \"$out/bin/genson\" # "
+  '';
+
+  nativeBuildInputs = [ unittestCheckHook setuptools ];
+
+  propagatedBuildInputs = [ jsonschema ];
+
+  pythonImportsCheck = [ pname ];
+
+  meta = with lib; {
+    description = "A powerful, user-friendly JSON Schema generator built in Python";
+    homepage = "https://github.com/wolverdude/genson/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ erictapen ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7fca1b3036eb..44c95a08ad30 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4889,6 +4889,8 @@ self: super: with self; {
 
   gensim = callPackage ../development/python-modules/gensim { };
 
+  genson = callPackage ../development/python-modules/genson { };
+
   gentools = callPackage ../development/python-modules/gentools { };
 
   genzshcomp = callPackage ../development/python-modules/genzshcomp { };
