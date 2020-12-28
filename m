From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.qutip: init at 4.5.2
Date: Mon, 28 Dec 2020 21:02:11 +0000
Message-ID: <103412.c751863135@nixpkgs.nixlore.dev>
In-Reply-To: <103412@nixpkgs.nixlore.dev>
References: <103412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103412#issuecomment-751863135
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to allow tests:
```
diff --git a/pkgs/development/python-modules/qutip/default.nix b/pkgs/development/python-modules/qutip/default.nix
index 14a13683272..b8a104d8cc7 100644
--- a/pkgs/development/python-modules/qutip/default.nix
+++ b/pkgs/development/python-modules/qutip/default.nix
@@ -43,17 +43,14 @@ buildPythonPackage rec {

   enableParallelBuilding = true;

-  buildPhase = ''
-  ${python.interpreter} setup.py --with-openmp bdist_wheel
-  '';
-
-  doCheck = false;
+  setupPyBuildFlags = "--with-openmp";

   checkInputs = [ hypothesis ];

   checkPhase = ''
     runHook preCheck
     pushd dist
+    HOME=$TMPDIR
     ${python.interpreter} -c 'import qutip.testing as qt; qt.run()'
     popd
     runHook postCheck
```
