From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.pypinyin: update meta
Date: Wed, 24 May 2023 06:07:35 +0000
Message-ID: <233745.patch.56219af82241@nixpkgs.nixlore.dev>
In-Reply-To: <233745@nixpkgs.nixlore.dev>
References: <233745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233745/commits/56219af82241a2d15306d0423ebf4b98b1bae360
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add format
- disable on unsupported Python releases
---
 pkgs/development/python-modules/pypinyin/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pypinyin/default.nix b/pkgs/development/python-modules/pypinyin/default.nix
index 27a424a76856..8175214d68d1 100644
--- a/pkgs/development/python-modules/pypinyin/default.nix
+++ b/pkgs/development/python-modules/pypinyin/default.nix
@@ -2,11 +2,15 @@
 , buildPythonPackage
 , fetchFromGitHub
 , pytestCheckHook
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "pypinyin";
   version = "0.49.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "mozillazg";
@@ -31,7 +35,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Chinese Characters to Pinyin - 汉字转拼音";
     homepage = "https://github.com/mozillazg/python-pinyin";
-    changelog = "https://github.com/mozillazg/python-pinyin/blob/master/CHANGELOG.rst";
+    changelog = "https://github.com/mozillazg/python-pinyin/blob/v${version}/CHANGELOG.rst";
     license = licenses.mit;
     maintainers = teams.tts.members;
   };
