From: "Matej Urbas" <matej.urbas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! removes pytest-runner dependency from setup.py
Date: Sun, 17 Jan 2021 11:19:17 +0000
Message-ID: <109615.patch.8efbb2791d0d@nixpkgs.nixlore.dev>
In-Reply-To: <109615@nixpkgs.nixlore.dev>
References: <109615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109615/commits/8efbb2791d0d453a2145d421a42c97f835c2044d
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hug/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hug/default.nix b/pkgs/development/python-modules/hug/default.nix
index 839c0ce387cf..872798c6ced8 100644
--- a/pkgs/development/python-modules/hug/default.nix
+++ b/pkgs/development/python-modules/hug/default.nix
@@ -1,6 +1,5 @@
 { lib , buildPythonPackage, fetchFromGitHub, isPy27
 , falcon
-, pytestrunner
 , requests
 , pytestCheckHook
 , marshmallow
@@ -22,7 +21,11 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ falcon requests ];
 
-  checkInputs = [ mock marshmallow pytestCheckHook pytestrunner numpy ];
+  checkInputs = [ mock marshmallow pytestCheckHook numpy ];
+
+  postPatch = ''
+    substituteInPlace setup.py --replace '"pytest-runner"' ""
+  '';
 
   preCheck = ''
     # some tests need the `hug` CLI on the PATH
