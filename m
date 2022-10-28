From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.caldav: 0.9.1 -> 0.10.0
Date: Fri, 28 Oct 2022 19:51:28 +0000
Message-ID: <198333.patch.7c5fdcbea4b1@nixpkgs.nixlore.dev>
In-Reply-To: <198333@nixpkgs.nixlore.dev>
References: <198333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198333/commits/7c5fdcbea4b1017a315e6c3904487a1f0ea9e939
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/caldav/default.nix         | 31 ++++++++++---------
 1 file changed, 17 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/caldav/default.nix b/pkgs/development/python-modules/caldav/default.nix
index 315260fb94c3..4c317ff67c7b 100644
--- a/pkgs/development/python-modules/caldav/default.nix
+++ b/pkgs/development/python-modules/caldav/default.nix
@@ -1,10 +1,11 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, pythonOlder
 , icalendar
 , lxml
 , nose
+, pytestCheckHook
+, pythonOlder
 , pytz
 , requests
 , six
@@ -14,13 +15,16 @@
 
 buildPythonPackage rec {
   pname = "caldav";
-  version = "0.9.1";
+  version = "0.10";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "python-caldav";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-Gil0v4pGyp5+TnYPjb8Vk0xTqnQKaeD8Ko/ZWhvkbUk=";
+    hash = "sha256-BghBuzeA2YpUwX2IeU3YF13ur0Vc5KfOTmVkfs69oEQ=";
   };
 
   propagatedBuildInputs = [
@@ -33,27 +37,26 @@ buildPythonPackage rec {
   checkInputs = [
     icalendar
     nose
-    tzlocal
+    pytestCheckHook
     pytz
+    tzlocal
   ];
 
-  checkPhase = ''
-    nosetests tests
-  '';
-
-  # xandikos and radicale is only a optional test dependency, not available for python3
+  # xandikos and radicale is only a optional test dependency, not available for Python 3
   postPatch = ''
     substituteInPlace setup.py \
-      --replace ", 'xandikos<0.2.4'" "" \
-      --replace ", 'radicale'" ""
+      --replace '"xandikos<0.2.4",' "" \
+      --replace '"radicale",' ""
   '';
 
-  pythonImportsCheck = [ "caldav" ];
+  pythonImportsCheck = [
+    "caldav"
+  ];
 
   meta = with lib; {
-    description = "This project is a CalDAV (RFC4791) client library for Python.";
+    description = "CalDAV (RFC4791) client library";
     homepage = "https://github.com/python-caldav/caldav";
-    license = licenses.asl20;
+    license = with licenses; [ asl20 gpl3Only ];
     maintainers = with maintainers; [ marenz dotlambda ];
   };
 }
