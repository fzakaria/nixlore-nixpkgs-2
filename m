From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python37Packages.pendulum: fix build add tests
Date: Tue, 11 Aug 2020 19:15:37 +0000
Message-ID: <95211.patch.9bd3e25d3c96@nixpkgs.nixlore.dev>
In-Reply-To: <95211@nixpkgs.nixlore.dev>
References: <95211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95211/commits/9bd3e25d3c96ace1c3b16d9fc0bcf54228ac5c56
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pendulum/default.nix       | 20 ++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pendulum/default.nix b/pkgs/development/python-modules/pendulum/default.nix
index 0b57205d6acf..5688090b0958 100644
--- a/pkgs/development/python-modules/pendulum/default.nix
+++ b/pkgs/development/python-modules/pendulum/default.nix
@@ -1,24 +1,30 @@
 { lib, fetchPypi, buildPythonPackage, pythonOlder
-, dateutil, pytzdata, typing
+, dateutil
+, importlib-metadata
+, poetry
 , poetry-core
+, pytzdata
+, typing
 }:
 
 buildPythonPackage rec {
   pname = "pendulum";
   version = "2.1.2";
-
   format = "pyproject";
 
-  nativeBuildInputs = [
-    poetry-core
-  ];
-
   src = fetchPypi {
     inherit pname version;
     sha256 = "b06a0ca1bfe41c990bbf0c029f0b6501a7f2ec4e38bfec730712015e8860f207";
   };
 
-  propagatedBuildInputs = [ dateutil pytzdata ] ++ lib.optional (pythonOlder "3.5") typing;
+  preBuild = ''
+    export HOME=$TMPDIR
+  '';
+
+  nativeBuildInputs = [ poetry-core ];
+  propagatedBuildInputs = [ dateutil pytzdata ]
+  ++ lib.optional (pythonOlder "3.5") typing
+  ++ lib.optionals (pythonOlder "3.8") [ importlib-metadata ];
 
   # No tests
   doCheck = false;
