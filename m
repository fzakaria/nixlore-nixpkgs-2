From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] python3.pkgs.commoncode: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:57 +0000
Message-ID: <150251.patch.56e5895c102e@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/56e5895c102eaf6d8d18dd60fec30e36e8bf7d2f
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/commoncode/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/commoncode/default.nix b/pkgs/development/python-modules/commoncode/default.nix
index 142245221312..fca42819b627 100644
--- a/pkgs/development/python-modules/commoncode/default.nix
+++ b/pkgs/development/python-modules/commoncode/default.nix
@@ -4,7 +4,7 @@
 , beautifulsoup4
 , buildPythonPackage
 , click
-, fetchPypi
+, fetchFromGitHub
 , intbitset
 , pytest-xdist
 , pytestCheckHook
@@ -22,9 +22,11 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.6";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-6SeU4u6pfDuGCgCYAO5fdbWBxW9XN3WvM8j6DwUlFwM=";
+  src = fetchFromGitHub {
+     owner = "nexB";
+     repo = "commoncode";
+     rev = "v30.0.0";
+     sha256 = "07s9qijnrzk2jpc0gzzg4p7ig7kxp7f2pp11prf5mvk74wc1bzbn";
   };
 
   dontConfigure = true;
