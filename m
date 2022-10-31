From: "Pierre Bourdon" <delroth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.austin-python: init at 1.4.2
Date: Mon, 31 Oct 2022 18:38:03 +0000
Message-ID: <198825.patch.5f4059170286@nixpkgs.nixlore.dev>
In-Reply-To: <198825@nixpkgs.nixlore.dev>
References: <198825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198825/commits/5f4059170286b7010b731f332b53f8a82bc26ab0
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/austin-python/default.nix  | 83 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 85 insertions(+)
 create mode 100644 pkgs/development/python-modules/austin-python/default.nix

diff --git a/pkgs/development/python-modules/austin-python/default.nix b/pkgs/development/python-modules/austin-python/default.nix
new file mode 100644
index 000000000000..f59aaacb0129
--- /dev/null
+++ b/pkgs/development/python-modules/austin-python/default.nix
@@ -0,0 +1,83 @@
+{ stdenv
+, lib
+, buildPythonPackage
+
+, austin
+, fetchFromGitHub
+, hatchling
+, hatch-vcs
+, poetry-core
+, protobuf
+, psutil
+, pytestCheckHook
+, pythonOlder
+, pythonRelaxDepsHook
+, toml
+}:
+
+buildPythonPackage rec {
+  pname = "austin-python";
+  version = "1.4.2";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "p403n1x87";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-ddzv17lxj+59NMEe13eUNUmuzezrLY5q08+2Rrocp9E=";
+  };
+
+  postPatch = ''
+    # Fixup paths to dependencies usually found in PATH.
+    substituteInPlace austin/tools/resolve.py \
+      --replace '"addr2line"' '"${stdenv.cc.bintools}/bin/addr2line"'
+    substituteInPlace austin/__init__.py \
+      --replace 'return self.BINARY' 'return "${austin}/bin/austin"'
+  '';
+
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+  nativeBuildInputs = [
+    hatchling
+    hatch-vcs
+    poetry-core
+    pythonRelaxDepsHook
+  ];
+
+  propagatedBuildInputs = [
+    protobuf
+    psutil
+    toml
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  pythonRelaxDeps = [ "protobuf" ];
+
+  disabledTests = [
+    # With the way we patch austin-python to find austin (from the Nix store
+    # instead of $PATH) the tests always find a proper austin binary, causing
+    # them to fail. This is fine, it just means the error condition this is
+    # trying to test cannot happen with Nix.
+    "test_async_invalid_binary"
+    "test_simple_invalid_binary"
+    "test_threaded_invalid_binary"
+
+    # https://github.com/P403n1x87/austin-python/pull/14
+    "test_threaded_bad_options"
+  ];
+
+  pythonImportsCheck = [ "austin" ];
+
+  meta = with lib; {
+    description = "Python wrapper for Austin, the CPython frame stack sampler";
+    homepage = "https://github.com/P403n1x87/austin-python";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ delroth ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e14a9347caad..d1611d0af892 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -752,6 +752,8 @@ self: super: with self; {
 
   aurorapy = callPackage ../development/python-modules/aurorapy { };
 
+  austin-python = callPackage ../development/python-modules/austin-python { };
+
   autarco = callPackage ../development/python-modules/autarco { };
 
   auth0-python = callPackage ../development/python-modules/auth0-python { };
