From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/79] pythonPackages.roombapy: switch to disabledTestPaths
Date: Sun, 07 Mar 2021 21:01:48 +0000
Message-ID: <115365.patch.0b356a42ba6b@nixpkgs.nixlore.dev>
In-Reply-To: <115365@nixpkgs.nixlore.dev>
References: <115365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115365/commits/0b356a42ba6b5481cab064fe4fcda1e38b7debb6
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/roombapy/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/roombapy/default.nix b/pkgs/development/python-modules/roombapy/default.nix
index 9c438bde7562..063f7ad40ac6 100644
--- a/pkgs/development/python-modules/roombapy/default.nix
+++ b/pkgs/development/python-modules/roombapy/default.nix
@@ -11,6 +11,7 @@
 buildPythonPackage rec {
   pname = "roombapy";
   version = "1.6.2-1";
+  format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "pschmitt";
@@ -19,13 +20,11 @@ buildPythonPackage rec {
     sha256 = "14k7bys479xwpa4alpdwphzmxm3x8kc48nfqnshn1wj94vyxc425";
   };
 
-  format = "pyproject";
-
   nativeBuildInputs = [ poetry ];
   propagatedBuildInputs = [ paho-mqtt ];
 
   checkInputs = [ hbmqtt pytest-asyncio pytestCheckHook ];
-  pytestFlagsArray = [ "tests/" "--ignore=tests/test_discovery.py" ];
+  disabledTestPaths = [ "tests/test_discovery.py" ];
   pythonImportsCheck = [ "roombapy" ];
 
   meta = with lib; {
