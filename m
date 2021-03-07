From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 68/81] pythonPackages.tenacity: switch to disabledTestPaths
Date: Sun, 07 Mar 2021 01:14:02 +0000
Message-ID: <115303.patch.e5ea068b656c@nixpkgs.nixlore.dev>
In-Reply-To: <115303@nixpkgs.nixlore.dev>
References: <115303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115303/commits/e5ea068b656c1e47d5c80aca13b87a12a45bc3a2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tenacity/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/tenacity/default.nix b/pkgs/development/python-modules/tenacity/default.nix
index 51f055d06607..8b6ddcd119bd 100644
--- a/pkgs/development/python-modules/tenacity/default.nix
+++ b/pkgs/development/python-modules/tenacity/default.nix
@@ -13,16 +13,17 @@ buildPythonPackage rec {
   };
 
   nativeBuildInputs = [ pbr setuptools_scm ];
+
   propagatedBuildInputs = [ six ]
+
     ++ lib.optionals isPy27 [ futures monotonic typing ];
 
   checkInputs = [ pytest sphinx tornado ]
     ++ lib.optionals isPy3k [ typeguard ];
-  checkPhase = if isPy27 then ''
-    pytest --ignore='tenacity/tests/test_asyncio.py'
-  '' else ''
-    pytest
-  '';
+
+  disabledTestPaths = lib.optionals isPy27 [
+    "tenacity/tests/test_asyncio.py"
+  ];
 
   meta = with lib; {
     homepage = "https://github.com/jd/tenacity";
