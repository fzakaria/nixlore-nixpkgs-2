From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] python310Packages.installer: bootstrap package
Date: Wed, 17 May 2023 15:42:48 +0000
Message-ID: <232451.patch.7203705c234b@nixpkgs.nixlore.dev>
In-Reply-To: <232451@nixpkgs.nixlore.dev>
References: <232451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232451/commits/7203705c234b260fdfcf7f7f87b90fd140a330ff
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/installer/default.nix      | 44 +++++++++++++++----
 1 file changed, 36 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/installer/default.nix b/pkgs/development/python-modules/installer/default.nix
index 9d3c8185322a..ff8d59272f80 100644
--- a/pkgs/development/python-modules/installer/default.nix
+++ b/pkgs/development/python-modules/installer/default.nix
@@ -1,36 +1,64 @@
 { lib
 , buildPythonPackage
-, pythonOlder
 , fetchFromGitHub
-, pytestCheckHook
+
+# bootstrap
 , flit-core
+, python
+
+# tests
+, installer
 , mock
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "installer";
   version = "0.7.0";
-  format = "pyproject";
+  format = "other";
 
   src = fetchFromGitHub {
     owner = "pradyunsg";
-    repo = pname;
-    rev = version;
+    repo = "installer";
+    rev = "refs/tags/${version}";
     hash = "sha256-thHghU+1Alpay5r9Dc3v7ATRFfYKV8l9qR0nbGOOX/A=";
   };
 
-  nativeBuildInputs = [ flit-core ];
+  nativeBuildInputs = [
+    flit-core
+  ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    ls -lah
+    mkdir -p $out/${python.sitePackages}
+    cp -a src/installer* $out/${python.sitePackages}
+    ${python.interpreter} -m compileall $out/${python.sitePackages}
+    runHook postInstall
+  '';
+
+  pythonImportsCheck = [
+    "installer"
+  ];
+
+  doCheck = false;
 
   nativeCheckInputs = [
-    pytestCheckHook
     mock
+    pytestCheckHook
   ];
 
+  passthru.tests = {
+    pytest = installer.overridePythonAttrs (oldAttrs: { doCheck = true; });
+  };
+
   meta = with lib; {
     changelog = "https://github.com/pypa/installer/blob/${src.rev}/docs/changelog.md";
     homepage = "https://github.com/pradyunsg/installer";
     description = "A low-level library for installing a Python package from a wheel distribution";
     license = licenses.mit;
-    maintainers = with maintainers; [ cpcloud fridh ];
+    maintainers = teams.python.members;
   };
 }
