From: "Matthias Thym" <git@thym.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] serverfiles: init at 0.3.0
Date: Tue, 03 Jan 2023 22:00:32 +0000
Message-ID: <208939.patch.9f798e46a4a2@nixpkgs.nixlore.dev>
In-Reply-To: <208939@nixpkgs.nixlore.dev>
References: <208939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208939/commits/9f798e46a4a23d483e9d1cb32bd88ba0f90878c6
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/serverfiles/default.nix    | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/serverfiles/default.nix

diff --git a/pkgs/development/python-modules/serverfiles/default.nix b/pkgs/development/python-modules/serverfiles/default.nix
new file mode 100644
index 000000000000..33f4dc4b2c90
--- /dev/null
+++ b/pkgs/development/python-modules/serverfiles/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, buildPythonPackage
+, pythonOlder
+, fetchFromGitHub
+, setuptools
+, setuptools-scm
+, requests
+}:
+
+buildPythonPackage rec {
+  pname = "serverfiles";
+  version = "0.3.0";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "biolab";
+    repo = pname;
+    rev = "refs/tags/${version}";
+    hash = "sha256-MjEqCPoHDd86vNlFMjdsSQ4+lZIJ9l4PjCkTUUkslJ0=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [ requests ];
+
+  doCheck = true;
+
+  pythonImportsCheck = [ "serverfiles" ];
+
+  meta = with lib; {
+    description = "A utility that accesses files on a HTTP server and stores them locally for reuse";
+    homepage = "https://orangedatamining.com/";
+    changelog = "https://github.com/biolab/serverfiles/releases/refs/tag/${version}";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ totoroot ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8c92526c62d0..f37ea993d8a7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10266,6 +10266,8 @@ self: super: with self; {
 
   servefile = callPackage ../development/python-modules/servefile { };
 
+  serverfiles = callPackage ../development/python-modules/serverfiles { };
+
   serverlessrepo = callPackage ../development/python-modules/serverlessrepo { };
 
   service-identity = callPackage ../development/python-modules/service-identity { };
