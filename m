From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] python3.pkgs.betacode: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:04 +0000
Message-ID: <150251.patch.d33eda7a463b@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/d33eda7a463bd4deacb28cc869c92f854ced222b
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/betacode/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/betacode/default.nix b/pkgs/development/python-modules/betacode/default.nix
index 79136e479d26..4d6d70313a20 100644
--- a/pkgs/development/python-modules/betacode/default.nix
+++ b/pkgs/development/python-modules/betacode/default.nix
@@ -1,10 +1,12 @@
-{ fetchPypi, buildPythonPackage, pygtrie, isPy3k, lib, }:
+{ fetchFromGitHub, buildPythonPackage, pygtrie, isPy3k, lib, }:
 buildPythonPackage rec {
   pname = "betacode";
   version = "1.0";
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0s84kd9vblbjz61q7zchx64a6hmdqb4lillna5ryh0g9ij76g6r5";
+  src = fetchFromGitHub {
+     owner = "matgrioni";
+     repo = "betacode";
+     rev = "v1.0";
+     sha256 = "1fcix00g7zwgwbi0gfzq544y8i10b8h5hlarq469isyh3x4jz08g";
   };
   preBuild = "echo > README.rst";
   # setup.py uses a python3 os.path.join
