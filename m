From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.charset-normalizer: add downstream tests
Date: Fri, 07 Jan 2022 17:05:42 +0000
Message-ID: <153870.patch.d74e0d32bd1d@nixpkgs.nixlore.dev>
In-Reply-To: <153870@nixpkgs.nixlore.dev>
References: <153870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153870/commits/d74e0d32bd1d97854844e3245bf7554fb07fede0
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/charset-normalizer/default.nix           | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/charset-normalizer/default.nix b/pkgs/development/python-modules/charset-normalizer/default.nix
index 9661700a2858..b40ef02fd6d9 100644
--- a/pkgs/development/python-modules/charset-normalizer/default.nix
+++ b/pkgs/development/python-modules/charset-normalizer/default.nix
@@ -3,6 +3,10 @@
 , fetchFromGitHub
 , pytestCheckHook
 , pythonOlder
+
+  # popular downstream dependencies
+, aiohttp
+, requests
 }:
 
 buildPythonPackage rec {
@@ -32,6 +36,8 @@ buildPythonPackage rec {
     "charset_normalizer"
   ];
 
+  passthru.tests = { inherit aiohttp requests; };
+
   meta = with lib; {
     description = "Python module for encoding and language detection";
     homepage = "https://charset-normalizer.readthedocs.io/";
