From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pytest-xdist: 2.1.0 -> 2.2.1
Date: Wed, 17 Feb 2021 09:27:10 +0000
Message-ID: <113383.patch.042c824fef14@nixpkgs.nixlore.dev>
In-Reply-To: <113383@nixpkgs.nixlore.dev>
References: <113383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113383/commits/042c824fef14ac9427a936a7a5171cdec9b69b93
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-xdist/default.nix            | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-xdist/default.nix b/pkgs/development/python-modules/pytest-xdist/default.nix
index 30e43c17c919..f383f6cbddc3 100644
--- a/pkgs/development/python-modules/pytest-xdist/default.nix
+++ b/pkgs/development/python-modules/pytest-xdist/default.nix
@@ -1,19 +1,19 @@
 { lib, fetchPypi, buildPythonPackage, execnet, pytest_6
-, setuptools_scm, pytest-forked, filelock, psutil, six, isPy3k }:
+, setuptools_scm, pytest-forked, filelock, psutil, isPy3k }:
 
 buildPythonPackage rec {
   pname = "pytest-xdist";
-  version = "2.1.0";
+  version = "2.2.1";
   disabled = !isPy3k;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0wh6pn66nncfs6ay0n863bgyriwsgppn8flx5l7551j1lbqkinc2";
+    sha256 = "sha256-cYiHKWiS+SaD9qUfJaOuWEmTsG9wds4eH9SC5ZqCIKI=";
   };
 
   nativeBuildInputs = [ setuptools_scm pytest_6 ];
   checkInputs = [ pytest_6 filelock ];
-  propagatedBuildInputs = [ execnet pytest-forked psutil six ];
+  propagatedBuildInputs = [ execnet pytest-forked psutil ];
 
   # pytest6 doesn't allow for new lines
   # capture_deprecated not compatible with latest pytest6
@@ -25,7 +25,7 @@ buildPythonPackage rec {
   '';
 
   meta = with lib; {
-    description = "py.test xdist plugin for distributed testing and loop-on-failing modes";
+    description = "pytest xdist plugin for distributed testing and loop-on-failing modes";
     homepage = "https://github.com/pytest-dev/pytest-xdist";
     license = licenses.mit;
     maintainers = with maintainers; [ dotlambda ];
