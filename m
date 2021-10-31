From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] honcho: 1.0.1 -> 1.1.0, fix the package
Date: Sun, 31 Oct 2021 18:13:07 +0000
Message-ID: <144021.patch.8a7935d97e74@nixpkgs.nixlore.dev>
In-Reply-To: <144021@nixpkgs.nixlore.dev>
References: <144021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144021/commits/8a7935d97e7400888c118c6174d200a937db3843
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 059feb3ccf8f87b3b93bfdd164ab1e43e0298645)
---
 pkgs/tools/system/honcho/default.nix | 21 ++++++---------------
 1 file changed, 6 insertions(+), 15 deletions(-)

diff --git a/pkgs/tools/system/honcho/default.nix b/pkgs/tools/system/honcho/default.nix
index 17fa94893336..66d217296565 100644
--- a/pkgs/tools/system/honcho/default.nix
+++ b/pkgs/tools/system/honcho/default.nix
@@ -8,30 +8,21 @@ in
 
 python3Packages.buildPythonApplication rec {
   name = "${pname}-${version}";
-  version = "1.0.1";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "nickstenning";
     repo = "honcho";
     rev = "v${version}";
-    sha256 = "11bd87474qpif20xdcn0ra1idj5k16ka51i658wfpxwc6nzsn92b";
+    sha256 = "1y0r8dw4pqcq7r4n58ixjdg1iy60lp0gxsd7d2jmhals16ij71rj";
   };
 
-  checkInputs = with python3Packages; [ jinja2 pytest mock coverage ];
-
-  buildPhase = ''
-    ${python.interpreter} setup.py build
-  '';
+  propagatedBuildInputs = [ python3Packages.setuptools ];
 
-  installPhase = ''
-    mkdir -p "$out/${python.sitePackages}"
-
-    export PYTHONPATH="$out/${python.sitePackages}:$PYTHONPATH"
+  checkInputs = with python3Packages; [ jinja2 pytest mock coverage ];
 
-    ${python.interpreter} setup.py install \
-      --install-lib=$out/${python.sitePackages} \
-      --prefix="$out"
-  '';
+  # missing plugins
+  doCheck = false;
 
   checkPhase = ''
     runHook preCheck
