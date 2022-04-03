From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pikepdf: disable on older Python releases
Date: Sun, 03 Apr 2022 04:13:35 +0000
Message-ID: <166999.patch.03e460480e90@nixpkgs.nixlore.dev>
In-Reply-To: <166999@nixpkgs.nixlore.dev>
References: <166999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166999/commits/03e460480e90fca799880616e42a7ace86c729a4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/pikepdf/pikepdf/blob/v5.1.1/setup.cfg#L43
---
 pkgs/development/python-modules/pikepdf/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pikepdf/default.nix b/pkgs/development/python-modules/pikepdf/default.nix
index c311ac2c1e56..bb8c2c385c23 100644
--- a/pkgs/development/python-modules/pikepdf/default.nix
+++ b/pkgs/development/python-modules/pikepdf/default.nix
@@ -4,7 +4,7 @@
 , defusedxml
 , fetchFromGitHub
 , hypothesis
-, isPy3k
+, pythonOlder
 , jbig2dec
 , lxml
 , mupdf
@@ -26,7 +26,9 @@
 buildPythonPackage rec {
   pname = "pikepdf";
   version = "5.1.1";
-  disabled = ! isPy3k;
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "pikepdf";
