From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 80/81] linkchecker: switch to pytestCheckHook
Date: Sun, 07 Mar 2021 01:14:14 +0000
Message-ID: <115303.patch.73621228833a@nixpkgs.nixlore.dev>
In-Reply-To: <115303@nixpkgs.nixlore.dev>
References: <115303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115303/commits/73621228833a96b6af25ae4f093a1818cb5a0f5b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/linkchecker/default.nix | 29 +++++++++++--------
 1 file changed, 17 insertions(+), 12 deletions(-)

diff --git a/pkgs/tools/networking/linkchecker/default.nix b/pkgs/tools/networking/linkchecker/default.nix
index ea96ab94037b..6f3a8e0d8c31 100644
--- a/pkgs/tools/networking/linkchecker/default.nix
+++ b/pkgs/tools/networking/linkchecker/default.nix
@@ -26,23 +26,28 @@ buildPythonApplication rec {
 
   checkInputs = [
     parameterized
-    pytest
+    pytestCheckHook
   ];
 
-  postPatch = ''
-    sed -i 's/^requests.*$/requests>=2.2/' requirements.txt
-    sed -i "s/'request.*'/'requests >= 2.2'/" setup.py
+  # postPatch = ''
+  #   sed -i 's/^requests.*$/requests>=2.2/' requirements.txt
+  #   sed -i "s/'request.*'/'requests >= 2.2'/" setup.py
+  # '';
+
+  # network tests fails on darwin
+  preCheck = ''
+    rm tests/test_network.py tests/checker/test_http*.py tests/checker/test_content_allows_robots.py tests/checker/test_noproxy.py
   '';
 
   # test_timeit2 is flakey, and depends sleep being precise to the milisecond
-  checkPhase = ''
-    ${lib.optionalString stdenv.isDarwin ''
-      # network tests fails on darwin
-      rm tests/test_network.py tests/checker/test_http*.py tests/checker/test_content_allows_robots.py tests/checker/test_noproxy.py
-    ''}
-      pytest --ignore=tests/checker/{test_telnet,telnetserver}.py \
-        -k 'not TestLoginUrl and not test_timeit2'
-  '';
+  disabledTestPaths = [
+    "tests/checker/{test_telnet,telnetserver}.py"
+  ];
+
+  disabledTests = [
+    "TestLoginUrl"
+    "test_timeit2"
+  ];
 
   meta = {
     description = "Check websites for broken links";
