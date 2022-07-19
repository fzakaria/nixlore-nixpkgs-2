From: =?utf-8?q?=C3=81tila_Saraiva?= <atilasaraiva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] deepwave: fixed ninja not being available at runtime
Date: Tue, 19 Jul 2022 00:01:58 +0000
Message-ID: <182024.patch.10d88dbcfec8@nixpkgs.nixlore.dev>
In-Reply-To: <182024@nixpkgs.nixlore.dev>
References: <182024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182024/commits/10d88dbcfec861b707f11f83c28efb4603b589e8
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/deepwave/default.nix          | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/deepwave/default.nix b/pkgs/development/python-modules/deepwave/default.nix
index 3341c3e2395e..c45115e53722 100644
--- a/pkgs/development/python-modules/deepwave/default.nix
+++ b/pkgs/development/python-modules/deepwave/default.nix
@@ -10,6 +10,12 @@
 , pytestCheckHook
 }:
 
+let
+  linePatch = ''
+    import os
+    os.environ['PATH'] = os.environ['PATH'] + ':${ninja}/bin'
+  '';
+in
 buildPythonPackage rec {
   pname = "deepwave";
   version = "0.0.12";
@@ -25,14 +31,19 @@ buildPythonPackage rec {
   # unable to find ninja although it is available, most likely because it looks for its pip version
   postPatch = ''
     substituteInPlace setup.cfg --replace "ninja" ""
+
+    # Adding ninja to the path forcibly
+    mv src/deepwave/__init__.py tmp
+    echo "${linePatch}" > src/deepwave/__init__.py
+    cat tmp >> src/deepwave/__init__.py
+    rm tmp
   '';
 
   # The source files are compiled at runtime and cached at the
   # $HOME/.cache folder, so for the check phase it is needed to
   # have a temporary home. This is also the reason ninja is not
   # needed at the nativeBuildInputs, since it will only be used
-  # at runtime. The user will have to add it to its nix-shell
-  # along with deepwave
+  # at runtime.
   preBuild = ''
     export HOME=$(mktemp -d)
   '';
@@ -40,7 +51,6 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ pytorch pybind11 ];
 
   checkInputs = [
-    ninja
     which
     scipy
     pytest-xdist
