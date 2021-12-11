From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] python3.pkgs.colorspacious: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:56 +0000
Message-ID: <150251.patch.216ee1ea5388@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/216ee1ea5388ca36bfc74ba3098d6f059b745879
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 .../python-modules/colorspacious/default.nix           | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/colorspacious/default.nix b/pkgs/development/python-modules/colorspacious/default.nix
index 6f75d343066a..17e39a2959a0 100644
--- a/pkgs/development/python-modules/colorspacious/default.nix
+++ b/pkgs/development/python-modules/colorspacious/default.nix
@@ -1,13 +1,15 @@
-{ lib, buildPythonPackage, fetchPypi, numpy
+{ lib, buildPythonPackage, fetchFromGitHub, numpy
 }:
 
 buildPythonPackage rec {
   pname = "colorspacious";
   version = "1.1.2";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "065n24zbm9ymy2gvf03vx5cggk1258vcjdaw8jn9v26arpl7542y";
+  src = fetchFromGitHub {
+     owner = "njsmith";
+     repo = "colorspacious";
+     rev = "v1.1.2";
+     sha256 = "0x7nkphr6g5ql5fvgss8l56rgiyjgh6fm8zzs73i94ci9wzlm63w";
   };
 
   propagatedBuildInputs = [
