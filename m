From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] python3.pkgs.coveralls: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:06:00 +0000
Message-ID: <150251.patch.409427818e95@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/409427818e95db1b843c12db8d320364a4265760
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/coveralls/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/coveralls/default.nix b/pkgs/development/python-modules/coveralls/default.nix
index 72e8f6d45a72..4c4f435df006 100644
--- a/pkgs/development/python-modules/coveralls/default.nix
+++ b/pkgs/development/python-modules/coveralls/default.nix
@@ -1,6 +1,6 @@
 { buildPythonPackage
 , lib
-, fetchPypi
+, fetchFromGitHub
 , isPy27
 , mock
 , pytest
@@ -20,9 +20,11 @@ buildPythonPackage rec {
   disabled = isPy27;
 
   # wanted by tests
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "b32a8bb5d2df585207c119d6c01567b81fba690c9c10a753bfe27a335bfc43ea";
+  src = fetchFromGitHub {
+     owner = "coveralls-clients";
+     repo = "coveralls-python";
+     rev = "3.3.1";
+     sha256 = "0ww5yamljj9w8zfg79pmqm00gs05wlsbqlvq6lqan4r20dgx0cgy";
   };
 
   checkInputs = [
