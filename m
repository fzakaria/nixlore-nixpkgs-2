From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] python3.pkgs.click-log: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:39 +0000
Message-ID: <150251.patch.c7142cbe3ba1@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/c7142cbe3ba1c0afb860b61700819032e2093fca
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/click-log/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/click-log/default.nix b/pkgs/development/python-modules/click-log/default.nix
index 3145d4775e39..249e165c41c1 100644
--- a/pkgs/development/python-modules/click-log/default.nix
+++ b/pkgs/development/python-modules/click-log/default.nix
@@ -1,12 +1,14 @@
-{ lib, buildPythonPackage, fetchPypi, click }:
+{ lib, buildPythonPackage, fetchFromGitHub, click }:
 
 buildPythonPackage rec {
   pname = "click-log";
   version = "0.3.2";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "16fd1ca3fc6b16c98cea63acf1ab474ea8e676849dc669d86afafb0ed7003124";
+  src = fetchFromGitHub {
+     owner = "click-contrib";
+     repo = "click-log";
+     rev = "0.3.2";
+     sha256 = "01zpjyqnyzrx6xi7cii2180bqdcg2a6b1sdbjijri8jv755r7ray";
   };
 
   propagatedBuildInputs = [ click ];
