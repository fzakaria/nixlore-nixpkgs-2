From: "beezow" <zbeezow@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ifcfg: init at 0.23
Date: Wed, 16 Mar 2022 23:29:08 +0000
Message-ID: <164515.patch.da56430378f8@nixpkgs.nixlore.dev>
In-Reply-To: <164515@nixpkgs.nixlore.dev>
References: <164515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164515/commits/da56430378f8cef711b441ec6c2bce5d58e97a10
X-GitHub-Login: beezow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ifcfg/default.nix          | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/ifcfg/default.nix

diff --git a/pkgs/development/python-modules/ifcfg/default.nix b/pkgs/development/python-modules/ifcfg/default.nix
new file mode 100644
index 000000000000..876a843f96d7
--- /dev/null
+++ b/pkgs/development/python-modules/ifcfg/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, fetchFromGitHub
+, python3Packages
+, iproute2
+}:
+
+python3Packages.buildPythonPackage rec{
+  pname = "ifcfg";
+  version = "0.23";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "ftao";
+    repo = "python-ifcfg";
+    rev = "releases/${version}";
+    hash = "sha256-j621Yx/LjLaHPZ1N95cUSGxl0qESISS+HeQJRETLeoo=";
+  };
+
+  propagatedBuildInputs = [ iproute2 ];
+
+  checkInputs = with python3Packages; [ nose mock iproute2 ];
+
+  pythonImportsCheck = [ "ifcfg" ];
+
+  meta = with lib; {
+    description = "A library for parsing ifconfig and ipconfig output";
+    homepage = "https://github.com/ftao/python-ifcfg";
+    license = licenses.bsd3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ beezow ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 720f463312ff..87fea4d01405 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3944,6 +3944,8 @@ in {
 
   ifconfig-parser = callPackage ../development/python-modules/ifconfig-parser { };
 
+  ifcfg = callPackage ../development/python-modules/ifcfg { };
+
   ifcopenshell = callPackage ../development/python-modules/ifcopenshell { };
 
   ignite = callPackage ../development/python-modules/ignite { };
