From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] python3.pkgs.clize: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:46 +0000
Message-ID: <150251.patch.acca2a93a85e@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/acca2a93a85e37f8d222bce1b3978bafa441be48
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/clize/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/clize/default.nix b/pkgs/development/python-modules/clize/default.nix
index 4f9a562543b9..f479c32afb9a 100644
--- a/pkgs/development/python-modules/clize/default.nix
+++ b/pkgs/development/python-modules/clize/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , python-dateutil
 , sigtools
 , six
@@ -17,9 +17,11 @@ buildPythonPackage rec {
   pname = "clize";
   version = "4.2.1";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "3177a028e4169d8865c79af82bdd441b24311d4bd9c0ae8803641882d340a51d";
+  src = fetchFromGitHub {
+     owner = "epsy";
+     repo = "clize";
+     rev = "4.2.1";
+     sha256 = "0l68bdmbyjrp8dwz7ww206r8jbmxx2wbwma99rcpyymm2dfikkhr";
   };
 
   checkInputs = [
