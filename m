From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] python3.pkgs.blis: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:17 +0000
Message-ID: <150251.patch.72b15d53b391@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/72b15d53b391b4c4b63907d0ca8b76751b6c34db
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/blis/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/blis/default.nix b/pkgs/development/python-modules/blis/default.nix
index 6f0370f044c6..efff298c4817 100644
--- a/pkgs/development/python-modules/blis/default.nix
+++ b/pkgs/development/python-modules/blis/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , cython
 , hypothesis
 , numpy
@@ -11,9 +11,11 @@ buildPythonPackage rec {
   pname = "blis";
   version = "0.7.5";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "833e01e9eaff4c01aa6e049bbc1e6acb9eca6ee513d7b35b5bf135d49705ad33";
+  src = fetchFromGitHub {
+     owner = "explosion";
+     repo = "cython-blis";
+     rev = "v0.7.5";
+     sha256 = "18npb3z8xqhs9ka2h55inzs1pdvqpss3p5fq30cv8jzfmlgwdc6l";
   };
 
   nativeBuildInputs = [
