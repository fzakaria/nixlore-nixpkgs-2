From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages3.gdtoolkit: fixup loose lark dependency
Date: Tue, 14 Feb 2023 08:34:02 +0000
Message-ID: <216280.patch.7eea6c93c0dc@nixpkgs.nixlore.dev>
In-Reply-To: <216280@nixpkgs.nixlore.dev>
References: <216280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216280/commits/7eea6c93c0dcb13daf7ecd817f1303a4c7b2f667
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gdtoolkit/default.nix      | 19 +++++--------------
 1 file changed, 5 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/gdtoolkit/default.nix b/pkgs/development/python-modules/gdtoolkit/default.nix
index 5323e12e4c55..16ce99613b1d 100644
--- a/pkgs/development/python-modules/gdtoolkit/default.nix
+++ b/pkgs/development/python-modules/gdtoolkit/default.nix
@@ -1,23 +1,14 @@
-{ lib, buildPythonPackage, fetchFromGitHub, pythonOlder, lark, docopt, pyyaml, setuptools }:
+{ lib, buildPythonPackage, fetchFromGitHub, pythonOlder, lark, docopt, pyyaml, setuptools, pythonRelaxDepsHook }:
 
-let lark080 = lark.overrideAttrs (old: rec {
-  # gdtoolkit needs exactly this lark version
-  version = "0.8.0";
-  src = fetchFromGitHub {
-    owner = "lark-parser";
-    repo = "lark";
-    rev = version;
-    sha256 = "su7kToZ05OESwRCMPG6Z+XlFUvbEb3d8DgsTEcPJMg4=";
-  };
-});
-
-in
 buildPythonPackage rec {
   pname = "gdtoolkit";
   version = "3.3.1";
 
+  nativeBuildInputs = [ pythonRelaxDepsHook ];
+  pythonRemoveDeps = [ "lark-parser" ];
+
   propagatedBuildInputs = [
-    lark080
+    lark
     docopt
     pyyaml
     setuptools
