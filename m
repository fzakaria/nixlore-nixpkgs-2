From: "Keshav Kini" <keshav.kini@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.docker-compose: package as a library
Date: Tue, 04 May 2021 16:46:17 +0000
Message-ID: <121716.patch.bc4048a95f61@nixpkgs.nixlore.dev>
In-Reply-To: <121716@nixpkgs.nixlore.dev>
References: <121716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121716/commits/bc4048a95f6177b67aecd7622e7fcce650cfed61
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So that mach-nix or similar tools can grab it when building Python
virtual environments.
---
 .../virtualization/docker-compose/default.nix | 48 -------------------
 .../python-modules/docker-compose/default.nix | 48 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 51 insertions(+), 49 deletions(-)
 delete mode 100644 pkgs/applications/virtualization/docker-compose/default.nix
 create mode 100644 pkgs/development/python-modules/docker-compose/default.nix

diff --git a/pkgs/applications/virtualization/docker-compose/default.nix b/pkgs/applications/virtualization/docker-compose/default.nix
deleted file mode 100644
index 233ee13ead88..000000000000
--- a/pkgs/applications/virtualization/docker-compose/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{ lib, buildPythonApplication, fetchPypi, pythonOlder
-, installShellFiles
-, mock, pytest, nose
-, pyyaml, backports_ssl_match_hostname, colorama, docopt
-, dockerpty, docker, ipaddress, jsonschema, requests
-, six, texttable, websocket_client, cached-property
-, enum34, functools32, paramiko, distro, python-dotenv
-}:
-
-buildPythonApplication rec {
-  version = "1.28.6";
-  pname = "docker-compose";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1d44906f7ab738ba2d1785130ed31b16111eee6dc5a1dbd7252091dae48c5281";
-  };
-
-  # lots of networking and other fails
-  doCheck = false;
-  nativeBuildInputs = [ installShellFiles ];
-  checkInputs = [ mock pytest nose ];
-  propagatedBuildInputs = [
-    pyyaml colorama dockerpty docker
-    ipaddress jsonschema requests six texttable websocket_client
-    docopt cached-property paramiko distro python-dotenv
-  ] ++ lib.optional (pythonOlder "3.7") backports_ssl_match_hostname
-  ++ lib.optional (pythonOlder "3.4") enum34
-  ++ lib.optional (pythonOlder "3.2") functools32;
-
-  postPatch = ''
-    # Remove upper bound on requires, see also
-    # https://github.com/docker/compose/issues/4431
-    sed -i "s/, < .*',$/',/" setup.py
-  '';
-
-  postInstall = ''
-    installShellCompletion --bash contrib/completion/bash/docker-compose
-    installShellCompletion --zsh contrib/completion/zsh/_docker-compose
-  '';
-
-  meta = with lib; {
-    homepage = "https://docs.docker.com/compose/";
-    description = "Multi-container orchestration for Docker";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ Frostman ];
-  };
-}
diff --git a/pkgs/development/python-modules/docker-compose/default.nix b/pkgs/development/python-modules/docker-compose/default.nix
new file mode 100644
index 000000000000..446be0d034f4
--- /dev/null
+++ b/pkgs/development/python-modules/docker-compose/default.nix
@@ -0,0 +1,48 @@
+{ lib, buildPythonPackage, fetchPypi, pythonOlder
+, installShellFiles
+, mock, pytest, nose
+, pyyaml, backports_ssl_match_hostname, colorama, docopt
+, dockerpty, docker, ipaddress, jsonschema, requests
+, six, texttable, websocket_client, cached-property
+, enum34, functools32, paramiko, distro, python-dotenv
+}:
+
+buildPythonPackage rec {
+  version = "1.28.6";
+  pname = "docker-compose";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1d44906f7ab738ba2d1785130ed31b16111eee6dc5a1dbd7252091dae48c5281";
+  };
+
+  # lots of networking and other fails
+  doCheck = false;
+  nativeBuildInputs = [ installShellFiles ];
+  checkInputs = [ mock pytest nose ];
+  propagatedBuildInputs = [
+    pyyaml colorama dockerpty docker
+    ipaddress jsonschema requests six texttable websocket_client
+    docopt cached-property paramiko distro python-dotenv
+  ] ++ lib.optional (pythonOlder "3.7") backports_ssl_match_hostname
+  ++ lib.optional (pythonOlder "3.4") enum34
+  ++ lib.optional (pythonOlder "3.2") functools32;
+
+  postPatch = ''
+    # Remove upper bound on requires, see also
+    # https://github.com/docker/compose/issues/4431
+    sed -i "s/, < .*',$/',/" setup.py
+  '';
+
+  postInstall = ''
+    installShellCompletion --bash contrib/completion/bash/docker-compose
+    installShellCompletion --zsh contrib/completion/zsh/_docker-compose
+  '';
+
+  meta = with lib; {
+    homepage = "https://docs.docker.com/compose/";
+    description = "Multi-container orchestration for Docker";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ Frostman ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 91a7a0fc7580..3b8594510419 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -323,7 +323,7 @@ in
 
   nix-prefetch-docker = callPackage ../build-support/docker/nix-prefetch-docker.nix { };
 
-  docker-compose = python3Packages.callPackage ../applications/virtualization/docker-compose {};
+  docker-compose = with python3Packages; toPythonApplication docker-compose;
 
   docker-ls = callPackage ../tools/misc/docker-ls { };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e5c57f0f6c36..3185d1992737 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2000,6 +2000,8 @@ in {
 
   docker_pycreds = callPackage ../development/python-modules/docker-pycreds { };
 
+  docker-compose = callPackage ../development/python-modules/docker-compose { };
+
   docker-py = callPackage ../development/python-modules/docker-py { };
 
   dockerspawner = callPackage ../development/python-modules/dockerspawner { };
