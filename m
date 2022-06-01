From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-compose: 1.29.2 -> 2.6.0
Date: Wed, 01 Jun 2022 21:25:09 +0000
Message-ID: <175843.patch.7fbf75031327@nixpkgs.nixlore.dev>
In-Reply-To: <175843@nixpkgs.nixlore.dev>
References: <175843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175843/commits/7fbf75031327091524fc8145b3367171685d00ee
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/docker-compose/default.nix | 57 +++++++------------
 pkgs/top-level/all-packages.nix               |  2 +-
 2 files changed, 21 insertions(+), 38 deletions(-)

diff --git a/pkgs/applications/virtualization/docker-compose/default.nix b/pkgs/applications/virtualization/docker-compose/default.nix
index fd67aa554f04..d4164807be2e 100644
--- a/pkgs/applications/virtualization/docker-compose/default.nix
+++ b/pkgs/applications/virtualization/docker-compose/default.nix
@@ -1,47 +1,30 @@
-{ lib, buildPythonApplication, fetchPypi, pythonOlder
-, installShellFiles
-, mock, pytest, nose
-, pyyaml, backports_ssl_match_hostname, colorama, docopt
-, dockerpty, docker, ipaddress, jsonschema, requests
-, six, texttable, websocket-client, cached-property
-, enum34, functools32, paramiko, distro, python-dotenv
+{
+  buildGoModule
+, fetchFromGitHub
+, lib
 }:
-
-buildPythonApplication rec {
-  version = "1.29.2";
+buildGoModule rec {
   pname = "docker-compose";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-TIzZ0h0jdBJ5PRi9MxEASe6a+Nqz/iwhO70HM5WbCbc=";
+  version = "2.6.0";
+  src = fetchFromGitHub {
+    owner = "docker";
+    repo = "compose";
+    rev = "v${version}";
+    sha256 = "sha256-Fg99ugaqH/jL3KUZ5Vh/SJnqzEyOaR/KuPFwt2oqXxM=";
   };
+  ldflags = [
+    "-X github.com/docker/compose/v2/internal.Version=${version}"
+  ];
 
-  # lots of networking and other fails
-  doCheck = false;
-  nativeBuildInputs = [ installShellFiles ];
-  checkInputs = [ mock pytest nose ];
-  propagatedBuildInputs = [
-    pyyaml colorama dockerpty docker
-    ipaddress jsonschema requests six texttable websocket-client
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
+  postFixup = ''
+    mv $out/bin/{cmd,docker-compose}
+    rm $out/bin/main
   '';
-
+  doCheck = false; # requires docker
+  vendorSha256 = "sha256-7uNQNO+EI90J2Btz2tnumKqd+AtVWON+Csh6tkTNKNA=";
   meta = with lib; {
-    homepage = "https://docs.docker.com/compose/";
     description = "Multi-container orchestration for Docker";
+    homepage = "https://docs.docker.com/compose/";
     license = licenses.asl20;
     maintainers = with maintainers; [ Frostman ];
   };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 19165528cefc..21d5dcaa87b7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -494,7 +494,7 @@ with pkgs;
 
   nix-prefetch-docker = callPackage ../build-support/docker/nix-prefetch-docker.nix { };
 
-  docker-compose = python3Packages.callPackage ../applications/virtualization/docker-compose {};
+  docker-compose = pkgs.callPackage ../applications/virtualization/docker-compose {};
 
   docker-ls = callPackage ../tools/misc/docker-ls { };
 
