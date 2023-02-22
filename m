From: "SnIcK" <ido.samuelson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.blobfile: init at 2.0.1
Date: Wed, 22 Feb 2023 01:27:58 +0000
Message-ID: <217609.patch.7c8f10a5988a@nixpkgs.nixlore.dev>
In-Reply-To: <217609@nixpkgs.nixlore.dev>
References: <217609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217609/commits/7c8f10a5988ada2a2bf51c99b93702f96669cc6d
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/blobfile/default.nix       | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/blobfile/default.nix

diff --git a/pkgs/development/python-modules/blobfile/default.nix b/pkgs/development/python-modules/blobfile/default.nix
new file mode 100644
index 000000000000..9d7a624739f0
--- /dev/null
+++ b/pkgs/development/python-modules/blobfile/default.nix
@@ -0,0 +1,27 @@
+{ buildPythonPackage, fetchPypi, setuptools, urllib3, pycryptodomex, lxml, filelock, lib }:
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
+    sha256 = "sha256-b1Gz6UjzCpLnNKl0sk/ND2pRhB/Qg96WiJkjFIE1jaI=";
+  };
+
+  buildInputs = [ setuptools ];
+
+  propagatedBuildInputs = [ urllib3 pycryptodomex lxml filelock ];
+
+  meta = with lib; {
+    description = "This is a library that provides a Python-like interface for reading local and remote files from blob storage";
+    license = licenses.mit;
+    maintainers = with maintainers; [ realsnick ];
+    homepage = "https://github.com/christopher-hesse/blobfile";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5e635de91633..aec3f053a67f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1328,6 +1328,8 @@ self: super: with self; {
 
   blis = callPackage ../development/python-modules/blis { };
 
+  blobfile = callPackage ../development/python-modules/blobfile { };
+
   blockchain = callPackage ../development/python-modules/blockchain { };
 
   blockdiag = callPackage ../development/python-modules/blockdiag { };
