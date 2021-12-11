From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] python3.pkgs.defusedxml: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:06:20 +0000
Message-ID: <150251.patch.fdd64a0c65e3@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/fdd64a0c65e31b123bead3ec09f3ff5f78b45fd2
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/defusedxml/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/defusedxml/default.nix b/pkgs/development/python-modules/defusedxml/default.nix
index 6ac1bab0845e..ad373c298ad4 100644
--- a/pkgs/development/python-modules/defusedxml/default.nix
+++ b/pkgs/development/python-modules/defusedxml/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , python
 }:
 
@@ -8,9 +8,11 @@ buildPythonPackage rec {
   pname = "defusedxml";
   version = "0.7.1";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1bb3032db185915b62d7c6209c5a8792be6a32ab2fedacc84e01b52c51aa3e69";
+  src = fetchFromGitHub {
+     owner = "tiran";
+     repo = "defusedxml";
+     rev = "v0.7.1";
+     sha256 = "0x2mmqf8g67bbvl66sxg1jnd0pyz1pc694nk554ipj4wkcd0w6ng";
   };
 
   checkPhase = ''
