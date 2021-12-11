From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] python3.pkgs.ColanderAlchemy: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:51 +0000
Message-ID: <150251.patch.d9ebb2ee9fac@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/d9ebb2ee9fac47d65262ff6b3fae325fdec61ac1
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 .../python-modules/colanderalchemy/default.nix         | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/colanderalchemy/default.nix b/pkgs/development/python-modules/colanderalchemy/default.nix
index 20f45f1fa75f..071009e35aaf 100644
--- a/pkgs/development/python-modules/colanderalchemy/default.nix
+++ b/pkgs/development/python-modules/colanderalchemy/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , colander
 , sqlalchemy
 }:
@@ -9,9 +9,11 @@ buildPythonPackage rec {
   pname = "ColanderAlchemy";
   version = "0.3.4";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "006wcfch2skwvma9bq3l06dyjnz309pa75h1rviq7i4pd9g463bl";
+  src = fetchFromGitHub {
+     owner = "stefanofontanelli";
+     repo = "ColanderAlchemy";
+     rev = "v0.3.4";
+     sha256 = "1j4c7lrra0cywj4zsx1z8yjldn63x8diwz6jjid8vq502smyz4ym";
   };
 
   propagatedBuildInputs = [ colander sqlalchemy ];
