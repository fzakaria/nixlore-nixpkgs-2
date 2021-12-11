From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] python3.pkgs.bleach: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:13 +0000
Message-ID: <150251.patch.a0828f2a061b@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/a0828f2a061bd131f6fbf2abf69043d16f0d5160
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/bleach/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/bleach/default.nix b/pkgs/development/python-modules/bleach/default.nix
index 6d3c7fffe6ad..2d10d0d40426 100644
--- a/pkgs/development/python-modules/bleach/default.nix
+++ b/pkgs/development/python-modules/bleach/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , pytestCheckHook
 , six
 , html5lib
@@ -14,9 +14,11 @@ buildPythonPackage rec {
   version = "4.1.0";
   disabled = pythonOlder "3.6";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-CQDYs366YagC7kCsAGH4wrXe4pwZJ90dIz4HXr9acdo=";
+  src = fetchFromGitHub {
+     owner = "mozilla";
+     repo = "bleach";
+     rev = "v4.1.0";
+     sha256 = "0ihp050fwq3vzd8i35jh6ab2r4sdxskp1lny8sca81nrbgqcgsv2";
   };
 
   propagatedBuildInputs = [
