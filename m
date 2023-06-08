From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.mwparserfromhell: remove pytest-runner
Date: Thu, 08 Jun 2023 20:38:38 +0000
Message-ID: <236735.patch.0ccec0e6e7dd@nixpkgs.nixlore.dev>
In-Reply-To: <236735@nixpkgs.nixlore.dev>
References: <236735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236735/commits/0ccec0e6e7dd183a046810de6549ed6bd46b81d3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add changelog to meta
---
 .../mwparserfromhell/default.nix               | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mwparserfromhell/default.nix b/pkgs/development/python-modules/mwparserfromhell/default.nix
index ea4019b2afeb..453ff24ef7bf 100644
--- a/pkgs/development/python-modules/mwparserfromhell/default.nix
+++ b/pkgs/development/python-modules/mwparserfromhell/default.nix
@@ -2,26 +2,38 @@
 , buildPythonPackage
 , fetchPypi
 , pytestCheckHook
-, pytest-runner
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "mwparserfromhell";
   version = "0.6.4";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-kr7JUorjTScok8yvK1J9+FwxT/KM+7MFY0BGewldg0w=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace '"pytest-runner"' ""
+  '';
+
   nativeCheckInputs = [
     pytestCheckHook
-    pytest-runner
+  ];
+
+  pythonImportsCheck = [
+    "mwparserfromhell"
   ];
 
   meta = with lib; {
     description = "MWParserFromHell is a parser for MediaWiki wikicode";
-    homepage = "https://mwparserfromhell.readthedocs.io/en/latest/";
+    homepage = "https://mwparserfromhell.readthedocs.io/";
+    changelog = "https://github.com/earwig/mwparserfromhell/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ melling ];
   };
