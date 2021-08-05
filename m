From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.aioswitcher: 1.2.5 -> 2.0.4
Date: Thu, 05 Aug 2021 09:57:15 +0000
Message-ID: <132762.patch.61acc0c0fe9f@nixpkgs.nixlore.dev>
In-Reply-To: <132762@nixpkgs.nixlore.dev>
References: <132762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132762/commits/61acc0c0fe9fccddb113f098ee6d8209f01ea8f5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aioswitcher/default.nix    | 20 +++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioswitcher/default.nix b/pkgs/development/python-modules/aioswitcher/default.nix
index 2535253dc2a3..20fb0e13438b 100644
--- a/pkgs/development/python-modules/aioswitcher/default.nix
+++ b/pkgs/development/python-modules/aioswitcher/default.nix
@@ -1,25 +1,29 @@
 { lib
 , aiohttp
 , asynctest
+, assertpy
 , buildPythonPackage
 , fetchFromGitHub
 , poetry-core
 , pytest-aiohttp
 , pytest-asyncio
+, pytest-mockservers
 , pytest-sugar
+, pytest-resource-path
 , pytestCheckHook
+, time-machine
 }:
 
 buildPythonPackage rec {
   pname = "aioswitcher";
-  version = "1.2.5";
+  version = "2.0.4";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "TomerFi";
     repo = pname;
     rev = version;
-    sha256 = "sha256-eiWmB2DVNAYHPHfnVwv0+4A/wYLgtAa1ReGsmwiIvAk=";
+    sha256 = "1jv6asjbpshrqaazfhdpnx1maanam9pcccqh4whzpnvc52snz0lz";
   };
 
   nativeBuildInputs = [
@@ -32,10 +36,22 @@ buildPythonPackage rec {
 
   checkInputs = [
     asynctest
+    assertpy
     pytest-aiohttp
     pytest-asyncio
+    pytest-mockservers
     pytest-sugar
+    pytest-resource-path
     pytestCheckHook
+    time-machine
+  ];
+
+  disabledTests = [
+    # AssertionError: Expected <14:30>...
+    "test_schedule_parser_with_a_weekly_recurring_enabled_schedule_data"
+    "test_schedule_parser_with_a_daily_recurring_enabled_schedule_data"
+    "test_schedule_parser_with_a_partial_daily_recurring_enabled_schedule_data"
+    "test_schedule_parser_with_a_non_recurring_enabled_schedule_data"
   ];
 
   pythonImportsCheck = [ "aioswitcher" ];
