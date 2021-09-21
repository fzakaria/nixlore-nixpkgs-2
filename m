From: "Andrea Scarpino" <andrea@scarpino.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] python3Packages.molecule-docker: init at 0.3.4
Date: Tue, 21 Sep 2021 22:41:37 +0000
Message-ID: <138849.patch.8c55b46dd3de@nixpkgs.nixlore.dev>
In-Reply-To: <138849@nixpkgs.nixlore.dev>
References: <138849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138849/commits/8c55b46dd3de66515572b7359f57ba76547881f7
X-GitHub-Login: ilpianista
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Molecule Docker Driver allows molecule users to test Ansible code using docker containers
---
 .../molecule-docker/default.nix               | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/molecule-docker/default.nix

diff --git a/pkgs/development/python-modules/molecule-docker/default.nix b/pkgs/development/python-modules/molecule-docker/default.nix
new file mode 100644
index 000000000000..aca92017a862
--- /dev/null
+++ b/pkgs/development/python-modules/molecule-docker/default.nix
@@ -0,0 +1,40 @@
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
+  version = "0.3.4";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "dc9a8ad60b70ede303805cd6865deb5fb9c162e67ff5e7d1a45eb7e58cd36b88";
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
+  # Disabled because there's a conflict when resolving the ansible dependency
+  doCheck = false;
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
index f7973ae3c446..3667484f68ff 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4659,6 +4659,8 @@ in {
 
   molecule = callPackage ../development/python-modules/molecule { };
 
+  molecule-docker = callPackage ../development/python-modules/molecule-docker { };
+
   mongodict = callPackage ../development/python-modules/mongodict { };
 
   mongoengine = callPackage ../development/python-modules/mongoengine { };
