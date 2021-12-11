From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] python3.pkgs.cloudpickle: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:48 +0000
Message-ID: <150251.patch.afb8ade6c2be@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/afb8ade6c2be9934f1ad1fa12df704c9bd4c1cbd
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 .../development/python-modules/cloudpickle/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cloudpickle/default.nix b/pkgs/development/python-modules/cloudpickle/default.nix
index f525b6e7f1df..2a4d7c5f2dd5 100644
--- a/pkgs/development/python-modules/cloudpickle/default.nix
+++ b/pkgs/development/python-modules/cloudpickle/default.nix
@@ -1,13 +1,15 @@
-{ lib, buildPythonPackage, fetchPypi, isPy27, pytest, mock }:
+{ lib, buildPythonPackage, fetchFromGitHub, isPy27, pytest, mock }:
 
 buildPythonPackage rec {
   pname = "cloudpickle";
   version = "1.6.0";
   disabled = isPy27; # abandoned upstream
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "9bc994f9e9447593bd0a45371f0e7ac7333710fcf64a4eb9834bf149f4ef2f32";
+  src = fetchFromGitHub {
+     owner = "cloudpipe";
+     repo = "cloudpickle";
+     rev = "v1.6.0";
+     sha256 = "1584d21d4rcpryn8yfz0pjnjprk4zm367m0razdcz8cjbsh0dxp6";
   };
 
   buildInputs = [ pytest mock ];
