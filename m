From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] python3.pkgs.beniget: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:02 +0000
Message-ID: <150251.patch.c9018dbc3e65@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/c9018dbc3e65e1066c81ad1271e26a4245f7af76
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/beniget/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/beniget/default.nix b/pkgs/development/python-modules/beniget/default.nix
index 51f641c51eb4..1b981e10d69a 100644
--- a/pkgs/development/python-modules/beniget/default.nix
+++ b/pkgs/development/python-modules/beniget/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , gast
 }:
 
@@ -8,9 +8,11 @@ buildPythonPackage rec {
   pname = "beniget";
   version = "0.4.1";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "75554b3b8ad0553ce2f607627dad3d95c60c441189875b98e097528f8e23ac0c";
+  src = fetchFromGitHub {
+     owner = "serge-sans-paille";
+     repo = "beniget";
+     rev = "0.4.1";
+     sha256 = "0zamp3a3qxs47lwd8sr89pa0w20hfri34k0r4dr07wg6fgk1jv52";
   };
 
   propagatedBuildInputs = [
