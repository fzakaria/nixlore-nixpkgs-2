From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] python3.pkgs.croniter: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:06:04 +0000
Message-ID: <150251.patch.9f7bf43a609c@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/9f7bf43a609ca35e8b4b5e8e0ba810a778fb77a6
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/croniter/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/croniter/default.nix b/pkgs/development/python-modules/croniter/default.nix
index 3628609259c1..c903f0689a74 100644
--- a/pkgs/development/python-modules/croniter/default.nix
+++ b/pkgs/development/python-modules/croniter/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , python-dateutil
 , pytestCheckHook
 , pytz
@@ -12,9 +12,11 @@ buildPythonPackage rec {
   pname = "croniter";
   version = "1.0.15";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "06c2smrjskd9di8lcpymcxmygncxr14932qjhslc37yyaafzq3d7";
+  src = fetchFromGitHub {
+     owner = "kiorky";
+     repo = "croniter";
+     rev = "1.0.15";
+     sha256 = "1n6nnzyifdy4yc54mj99cvapqz0xr36vhpd29j8ifxk9gl5pj04n";
   };
 
   propagatedBuildInputs = [
