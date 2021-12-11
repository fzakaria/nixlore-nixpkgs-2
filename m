From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] python3.pkgs.branca: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:23 +0000
Message-ID: <150251.patch.30eb445d188d@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/30eb445d188d8df031f8d3ef072a34d481a8e233
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/branca/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/branca/default.nix b/pkgs/development/python-modules/branca/default.nix
index 4251c88058cd..39019b64b950 100644
--- a/pkgs/development/python-modules/branca/default.nix
+++ b/pkgs/development/python-modules/branca/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , pytest
 , jinja2
 , selenium
@@ -12,9 +12,11 @@ buildPythonPackage rec {
   pname = "branca";
   version = "0.4.2";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "c111453617b17ab2bda60a4cd71787d6f2b59c85cdf71ab160a737606ac66c31";
+  src = fetchFromGitHub {
+     owner = "python-visualization";
+     repo = "branca";
+     rev = "v0.4.2";
+     sha256 = "016gvpmw5hggs1q77f9k014k7mb03yxk1aashyd24cw908zjlqgz";
   };
 
   checkInputs = [ pytest selenium ];
