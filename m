From: "Lars Rasmusson" <Lars.Rasmusson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.coolprop: init at 6.4.3
Date: Wed, 28 Dec 2022 17:11:25 +0000
Message-ID: <208130.patch.39fc0d3cf936@nixpkgs.nixlore.dev>
In-Reply-To: <208130@nixpkgs.nixlore.dev>
References: <208130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208130/commits/39fc0d3cf9364f60cc171d81fdcc82575812601c
X-GitHub-Login: larsr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/coolprop/default.nix       | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/coolprop/default.nix

diff --git a/pkgs/development/python-modules/coolprop/default.nix b/pkgs/development/python-modules/coolprop/default.nix
new file mode 100644
index 000000000000..59d81d45561a
--- /dev/null
+++ b/pkgs/development/python-modules/coolprop/default.nix
@@ -0,0 +1,52 @@
+{ lib
+, git
+, gcc
+, buildPythonPackage
+, fetchFromGitHub
+, setuptools
+, wheel
+, cython
+, requests
+, jinja2
+, pyyaml
+}:
+buildPythonPackage rec {
+  pname = "coolprop";
+  version = "6.4.3";
+  #format = "other";
+
+  src = fetchFromGitHub {
+    owner = "CoolProp";
+    repo = "CoolProp";
+    rev = "v${version}";
+    fetchSubmodules = true;
+    hash = "sha256-VU8DEitcfEIIVAsfBc1XfZDh5tQOWAGtRAk5r9ln/hQ=";
+  };
+
+  nativeBuildInputs = [
+    cython
+    git
+    gcc
+  ];
+
+  propagatedBuildInputs = [
+    setuptools
+    wheel
+    requests
+    jinja2
+    pyyaml
+  ];
+
+  preBuild = ''
+    cd ./wrappers/Python
+  '';
+
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/CoolProp/CoolProp";
+    description = "Thermophysical properties for the masses";
+    license = licenses.mit;
+    maintainers = with maintainers; [ larsr ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fdbdb1f1c384..151ae96c617d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1981,6 +1981,8 @@ self: super: with self; {
 
   cookiecutter = callPackage ../development/python-modules/cookiecutter { };
 
+  coolprop = callPackage ../development/python-modules/coolprop { };
+
   cookies = callPackage ../development/python-modules/cookies { };
 
   coordinates = callPackage ../development/python-modules/coordinates { };
