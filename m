From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.threadloop: init 1.0.2
Date: Fri, 03 Sep 2021 00:54:25 +0000
Message-ID: <136530.patch.68aee41bba2b@nixpkgs.nixlore.dev>
In-Reply-To: <136530@nixpkgs.nixlore.dev>
References: <136530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136530/commits/68aee41bba2bf13c80a2f291a7abc3688f7c71ff
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/threadloop/default.nix     | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/threadloop/default.nix

diff --git a/pkgs/development/python-modules/threadloop/default.nix b/pkgs/development/python-modules/threadloop/default.nix
new file mode 100644
index 000000000000..767529993d01
--- /dev/null
+++ b/pkgs/development/python-modules/threadloop/default.nix
@@ -0,0 +1,43 @@
+{ lib, buildPythonPackage, fetchPypi
+, tornado
+, flake8, ipdb, pytest, pytest-cov, twine, zest_releaser, coveralls
+}:
+
+buildPythonPackage rec {
+  pname = "threadloop";
+  version = "1.0.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "8b180aac31013de13c2ad5c834819771992d350267bddb854613ae77ef571944";
+  };
+
+  propagatedBuildInputs = [
+    tornado
+  ];
+
+  checkInputs = [
+    flake8
+    ipdb
+    pytest
+    pytest-cov
+    twine
+    zest_releaser
+    coveralls
+  ];
+  checkPhase = ''
+    pytest
+  '';
+  # ImportError: cannot import name 'ThreadLoop' from 'threadloop'
+  doCheck = false;
+
+  pythonImportsCheck = [ "threadloop" ];
+
+  meta = with lib; {
+    description = "A library to run tornado coroutines from synchronous Python";
+    downloadPage = "https://pypi.org/project/threadloop/";
+    homepage = "https://github.com/GoodPete/threadloop";
+    license = licenses.mit;
+    maintainers = with maintainers; [ superherointj ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index de99651cca6a..efff51858703 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8778,6 +8778,8 @@ in {
 
   thinc = callPackage ../development/python-modules/thinc { };
 
+  threadloop = callPackage ../development/python-modules/threadloop { };
+
   threadpool = callPackage ../development/python-modules/threadpool { };
 
   threadpoolctl = callPackage ../development/python-modules/threadpoolctl { };
