From: "SnIcK" <ido.samuelson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.blobfile: init at 2.0.1
Date: Sun, 05 Mar 2023 06:53:29 +0000
Message-ID: <219647.patch.7e4ddf69e2f7@nixpkgs.nixlore.dev>
In-Reply-To: <219647@nixpkgs.nixlore.dev>
References: <219647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219647/commits/7e4ddf69e2f7a4ac317ac698cb09ebc1aae2cc29
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/blobfile/default.nix       | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/blobfile/default.nix

diff --git a/pkgs/development/python-modules/blobfile/default.nix b/pkgs/development/python-modules/blobfile/default.nix
new file mode 100644
index 000000000000..0210082d923d
--- /dev/null
+++ b/pkgs/development/python-modules/blobfile/default.nix
@@ -0,0 +1,45 @@
+{ buildPythonPackage
+, fetchPypi
+, setuptools
+, urllib3
+, pycryptodomex
+, lxml
+, filelock
+, lib
+}:
+
+buildPythonPackage rec {
+  pname = "blobfile";
+  version = "2.0.1";
+
+  format = "wheel";
+
+  src = fetchPypi {
+    inherit pname version format;
+    python = "py3";
+    dist = "py3";
+
+    hash = "sha256-b1Gz6UjzCpLnNKl0sk/ND2pRhB/Qg96WiJkjFIE1jaI=";
+  };
+
+  propagatedBuildInputs = [
+    urllib3
+    pycryptodomex
+    lxml
+    filelock
+  ];
+
+
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "blobfile"
+  ];
+
+  meta = with lib; {
+    description = "This is a library that provides a Python-like interface for reading local and remote files from blob storage";
+    license = licenses.mit;
+    maintainers = with maintainers; [ realsnick ];
+    homepage = "https://github.com/christopher-hesse/blobfile";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bfbfb1504357..040662ff7209 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1328,6 +1328,8 @@ self: super: with self; {
 
   blis = callPackage ../development/python-modules/blis { };
 
+  blobfile = callPackage ../development/python-modules/blobfile { };
+
   blockchain = callPackage ../development/python-modules/blockchain { };
 
   blockdiag = callPackage ../development/python-modules/blockdiag { };
