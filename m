From: "Michael Francis" <edude03@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pinned a few packages that relied on pyjwt1
Date: Tue, 18 May 2021 01:35:51 +0000
Message-ID: <123430.patch.6ddee8aac665@nixpkgs.nixlore.dev>
In-Reply-To: <123430@nixpkgs.nixlore.dev>
References: <123430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123430/commits/6ddee8aac665a632e442f2ceb688a3f0cc93ff50
X-GitHub-Login: edude03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mwoauth/default.nix         | 4 ++--
 pkgs/development/python-modules/oauthlib/default.nix        | 4 ++--
 pkgs/development/python-modules/python-smarttub/default.nix | 6 +++---
 pkgs/development/python-modules/twilio/default.nix          | 4 ++--
 4 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/mwoauth/default.nix b/pkgs/development/python-modules/mwoauth/default.nix
index 8743329917e7..cd2f851f0ce9 100644
--- a/pkgs/development/python-modules/mwoauth/default.nix
+++ b/pkgs/development/python-modules/mwoauth/default.nix
@@ -1,7 +1,7 @@
 { lib
 , buildPythonPackage
 , six
-, pyjwt
+, pyjwt1
 , requests
 , oauthlib
 , requests_oauthlib
@@ -19,7 +19,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     oauthlib
-    pyjwt
+    pyjwt1
     requests
     requests_oauthlib
     six
diff --git a/pkgs/development/python-modules/oauthlib/default.nix b/pkgs/development/python-modules/oauthlib/default.nix
index 5c4cbc78adb7..9ef40edee21b 100644
--- a/pkgs/development/python-modules/oauthlib/default.nix
+++ b/pkgs/development/python-modules/oauthlib/default.nix
@@ -5,7 +5,7 @@
 , pytest
 , cryptography
 , blinker
-, pyjwt
+, pyjwt1
 }:
 
 buildPythonPackage rec {
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   };
 
   checkInputs = [ mock pytest ];
-  propagatedBuildInputs = [ cryptography blinker pyjwt ];
+  propagatedBuildInputs = [ cryptography blinker pyjwt1 ];
 
   checkPhase = ''
     py.test tests/
diff --git a/pkgs/development/python-modules/python-smarttub/default.nix b/pkgs/development/python-modules/python-smarttub/default.nix
index 380b1738964b..df7fb71ef946 100644
--- a/pkgs/development/python-modules/python-smarttub/default.nix
+++ b/pkgs/development/python-modules/python-smarttub/default.nix
@@ -4,7 +4,7 @@
 , buildPythonPackage
 , fetchFromGitHub
 , inflection
-, pyjwt
+, pyjwt1
 , pytest-asyncio
 , pytestCheckHook
 , python-dateutil
@@ -26,7 +26,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     aiohttp
     inflection
-    pyjwt
+    pyjwt1
     python-dateutil
   ];
 
@@ -43,6 +43,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/mdz/python-smarttub";
     license = with licenses; [ mit ];
     maintainers = with maintainers; [ fab ];
-    broken = pyjwt.version != "1.7.1";
+    broken = pyjwt1.version != "1.7.1";
   };
 }
diff --git a/pkgs/development/python-modules/twilio/default.nix b/pkgs/development/python-modules/twilio/default.nix
index 367117e17e83..3ff2603368b3 100644
--- a/pkgs/development/python-modules/twilio/default.nix
+++ b/pkgs/development/python-modules/twilio/default.nix
@@ -3,7 +3,7 @@
 , fetchFromGitHub
 , mock
 , nose
-, pyjwt
+, pyjwt1
 , pysocks
 , pytz
 , requests
@@ -23,7 +23,7 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
-    pyjwt
+    pyjwt1
     pysocks
     pytz
     requests
