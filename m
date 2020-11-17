From: "Basile Henry" <bjm.henry@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] setuptools: Move untar/retar to buildPhase
Date: Tue, 17 Nov 2020 00:17:54 +0000
Message-ID: <104009.patch.359359d1cb00@nixpkgs.nixlore.dev>
In-Reply-To: <104009@nixpkgs.nixlore.dev>
References: <104009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104009/commits/359359d1cb0056ceb8bfb21feba021ff17fdf97b
X-GitHub-Login: basile-henry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/setuptools/default.nix           | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/setuptools/default.nix b/pkgs/development/python-modules/setuptools/default.nix
index 5f8298a19cb0..7937ee848427 100644
--- a/pkgs/development/python-modules/setuptools/default.nix
+++ b/pkgs/development/python-modules/setuptools/default.nix
@@ -34,15 +34,16 @@ let
     buildPhase = ''
       ${python.pythonForBuild.interpreter} bootstrap.py
       ${python.pythonForBuild.interpreter} setup.py sdist --formats=gztar
+
+      # Here we untar the sdist and retar it in order to control the timestamps
+      # of all the files included
+      tar -xzf dist/${pname}-${version}.post0.tar.gz -C dist/
+      tar -czf dist/${name} -C dist/ --mtime='1970-01-01' ${pname}-${version}.post0
     '';
 
-    # Here we untar the sdist and retar it in order to control the timestamps
-    # of all the files included
     installPhase = ''
-      echo "Repackaging sdist..."
-      mkdir temp
-      tar -xzf dist/*.tar.gz -C temp/
-      tar -czf $out -C temp/ --mtime='1970-01-01' ${pname}-${version}.post0
+      echo "Moving sdist..."
+      mv dist/${name} $out
     '';
   };
 in buildPythonPackage rec {
