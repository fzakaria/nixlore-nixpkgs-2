From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 73/79] devpi-server: switch to disabledTestPaths
Date: Sun, 07 Mar 2021 21:02:03 +0000
Message-ID: <115365.patch.947edb499bc4@nixpkgs.nixlore.dev>
In-Reply-To: <115365@nixpkgs.nixlore.dev>
References: <115365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115365/commits/947edb499bc4d7b9069fdc0a19617ac54c3c61e7
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/devpi-server/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/devpi-server/default.nix b/pkgs/development/tools/devpi-server/default.nix
index 8a484a23349c..5f5c268e1d85 100644
--- a/pkgs/development/tools/devpi-server/default.nix
+++ b/pkgs/development/tools/devpi-server/default.nix
@@ -42,21 +42,26 @@ python3Packages.buildPythonApplication rec {
     export PATH=$PATH:$out/bin
     export HOME=$TMPDIR
   '';
+
   pytestFlagsArray = [
     "./test_devpi_server"
     "--slow"
     "-rfsxX"
-    "--ignore=test_devpi_server/test_nginx_replica.py"
-    "--ignore=test_devpi_server/test_streaming_nginx.py"
-    "--ignore=test_devpi_server/test_streaming_replica_nginx.py"
   ];
+
+  disabledTestPaths = [
+    "test_devpi_server/test_nginx_replica.py"
+    "test_devpi_server/test_streaming_nginx.py"
+    "test_devpi_server/test_streaming_replica_nginx.py"
+  ];
+
   disabledTests = [
     "root_passwd_hash_option"
     "TestMirrorIndexThings"
   ];
 
   meta = with lib;{
-    homepage = "http://doc.devpi.net";
+    homepage = "https://doc.devpi.net";
     description = "Github-style pypi index server and packaging meta tool";
     license = licenses.mit;
     maintainers = with maintainers; [ makefu ];
