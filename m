From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pythonPackages.molecule-docker: init at 1.1.0
Date: Mon, 24 Jan 2022 21:36:39 +0000
Message-ID: <156612.patch.0bf5ea24992f@nixpkgs.nixlore.dev>
In-Reply-To: <156612@nixpkgs.nixlore.dev>
References: <156612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156612/commits/0bf5ea24992f54b6ce6eeeb0a5572b58848f50d5
X-GitHub-Login: ilpianista
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../molecule-docker/default.nix               | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/molecule-docker/default.nix

diff --git a/pkgs/development/python-modules/molecule-docker/default.nix b/pkgs/development/python-modules/molecule-docker/default.nix
new file mode 100644
index 000000000000..6661310e8661
--- /dev/null
+++ b/pkgs/development/python-modules/molecule-docker/default.nix
@@ -0,0 +1,38 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools-scm
+, docker
+, requests
+, molecule
+}:
+
+buildPythonPackage rec {
+  pname = "molecule-docker";
+  version = "1.1.0";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1gsjc9wi6l48k1v33wjqf7y4fxzl8mqswnhjfl7zdnqhbwwk6lg1";
+  };
+
+  propagatedBuildInputs = [
+    docker
+    molecule
+    requests
+  ];
+
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
+
+  pythonImportsCheck = [ "molecule_docker" ];
+
+  meta = {
+    description = "Molecule Docker Driver allows molecule users to test Ansible code using docker containers";
+    homepage = "https://github.com/ansible-community/molecule-docker";
+    maintainers = with lib.maintainers; [ ilpianista ];
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c8204263caf4..0e70de4e6222 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5490,6 +5490,8 @@ in {
 
   molecule = callPackage ../development/python-modules/molecule { };
 
+  molecule-docker = callPackage ../development/python-modules/molecule-docker { };
+
   monero = callPackage ../development/python-modules/monero { };
 
   mongomock = callPackage ../development/python-modules/mongomock { };
