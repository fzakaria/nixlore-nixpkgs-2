From: "Basile Henry" <bjm.henry@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] setuptools: Fix timestamps in sdist
Date: Tue, 17 Nov 2020 00:17:53 +0000
Message-ID: <104009.patch.4f0d61911a06@nixpkgs.nixlore.dev>
In-Reply-To: <104009@nixpkgs.nixlore.dev>
References: <104009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104009/commits/4f0d61911a06538d1b46976125a019cca823cdd9
X-GitHub-Login: basile-henry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/setuptools/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/setuptools/default.nix b/pkgs/development/python-modules/setuptools/default.nix
index 51a7330db678..5f8298a19cb0 100644
--- a/pkgs/development/python-modules/setuptools/default.nix
+++ b/pkgs/development/python-modules/setuptools/default.nix
@@ -36,9 +36,13 @@ let
       ${python.pythonForBuild.interpreter} setup.py sdist --formats=gztar
     '';
 
+    # Here we untar the sdist and retar it in order to control the timestamps
+    # of all the files included
     installPhase = ''
-      echo "Moving sdist..."
-      mv dist/*.tar.gz $out
+      echo "Repackaging sdist..."
+      mkdir temp
+      tar -xzf dist/*.tar.gz -C temp/
+      tar -czf $out -C temp/ --mtime='1970-01-01' ${pname}-${version}.post0
     '';
   };
 in buildPythonPackage rec {
