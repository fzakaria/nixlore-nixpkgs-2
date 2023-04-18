From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.conda-package-streaming: init at 0.9.0
Date: Tue, 18 Apr 2023 20:57:22 +0000
Message-ID: <226930.patch.48f49e271c24@nixpkgs.nixlore.dev>
In-Reply-To: <226930@nixpkgs.nixlore.dev>
References: <226930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226930/commits/48f49e271c2473c6bcad97571555d46dee8e9f3f
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../conda-package-streaming/default.nix       | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/conda-package-streaming/default.nix

diff --git a/pkgs/development/python-modules/conda-package-streaming/default.nix b/pkgs/development/python-modules/conda-package-streaming/default.nix
new file mode 100644
index 000000000000..18c37bdcf3de
--- /dev/null
+++ b/pkgs/development/python-modules/conda-package-streaming/default.nix
@@ -0,0 +1,41 @@
+{ lib
+, stdenv
+, buildPythonPackage
+, fetchFromGitHub
+, boto3
+, bottle
+, requests
+, zstandard
+}:
+
+buildPythonPackage rec {
+
+  pname = "conda-package-streaming";
+  version = "0.9.0";
+
+  format = "flit";
+
+  src = fetchFromGitHub {
+    owner = "conda";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-UTql2M+9eFDuHOwLYYKJ751wEcOfLJYzfU6+WF8Je2g=";
+  };
+
+  propagatedBuildInputs = [
+    boto3
+    bottle
+    requests
+    zstandard
+  ];
+
+  pythonImportsCheck = [ "conda_package_streaming" ];
+
+  meta = with lib; {
+    description = "A library to read new and old format .conda and .tar.bz2 conda packages";
+    homepage = "https://github.com/conda/conda-package-streaming";
+    # lazy_wheel.py inherits MIT from pip, all else is BSD3
+    license = with licenses; [ bsd3 mit ];
+    maintainers = with maintainers; [ r-burns ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e094604801d2..6af7bc477edc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1997,6 +1997,8 @@ self: super: with self; {
 
   conda = callPackage ../development/python-modules/conda { };
 
+  conda-package-streaming = callPackage ../development/python-modules/conda-package-streaming { };
+
   confection = callPackage ../development/python-modules/confection { };
 
   configargparse = callPackage ../development/python-modules/configargparse { };
