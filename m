From: "Maksym Balatsko" <maksym.balatsko-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.faker: 17.3.0 -> 19.6.2
Date: Thu, 05 Oct 2023 16:05:07 +0000
Message-ID: <259210.patch.5142a8cdc4cf@nixpkgs.nixlore.dev>
In-Reply-To: <259210@nixpkgs.nixlore.dev>
References: <259210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259210/commits/5142a8cdc4cf3c3feafd1f1b33825ca1d300f79b
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/joke2k/faker/compare/v17.3.0...v19.6.2

Changelog: https://github.com/joke2k/faker/blob/v19.6.2/CHANGELOG.md
---
 .../python-modules/faker/default.nix          | 28 +++++++------------
 1 file changed, 10 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/faker/default.nix b/pkgs/development/python-modules/faker/default.nix
index 7e26264bc3e7..1cf483d0dc5e 100644
--- a/pkgs/development/python-modules/faker/default.nix
+++ b/pkgs/development/python-modules/faker/default.nix
@@ -1,47 +1,39 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , freezegun
-, pillow
 , pytestCheckHook
 , python-dateutil
-, text-unidecode
-, ukpostcodeparser
 , validators
 }:
 
 buildPythonPackage rec {
   pname = "faker";
-  version = "17.3.0";
+  version = "19.6.2";
 
-  src = fetchPypi {
-    pname = "Faker";
-    inherit version;
-    hash = "sha256-JrKGSlMyCU8sfzlo3uurzmm+Oe1dtNvyK0+guj0aza4=";
+  src = fetchFromGitHub {
+    owner = "joke2k";
+    repo = "faker";
+    rev = "v${version}";
+    hash = "sha256-Ex1bGztYXoysdpkXbT4P3M9smBRjcwlURvkOKHYE6ss=";
   };
 
   propagatedBuildInputs = [
     python-dateutil
-    text-unidecode
   ];
 
   nativeCheckInputs = [
-    freezegun
-    pillow
     pytestCheckHook
-    ukpostcodeparser
+    freezegun
     validators
   ];
 
-  # avoid tests which import random2, an abandoned library
-  pytestFlagsArray = [
-    "--ignore=tests/providers/test_ssn.py"
-  ];
   pythonImportsCheck = [ "faker" ];
 
   meta = with lib; {
     description = "Python library for generating fake user data";
-    homepage = "http://faker.rtfd.org";
+    homepage = "https://faker.readthedocs.io";
+    changelog = "https://github.com/joke2k/faker/blob/${src.rev}/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ lovek323 ];
   };
