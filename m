From: "Igor Brylyov" <movefasta@dezcom.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ifcfg: init at 0.23
Date: Thu, 13 Apr 2023 07:25:52 +0000
Message-ID: <225976.patch.791355e38063@nixpkgs.nixlore.dev>
In-Reply-To: <225976@nixpkgs.nixlore.dev>
References: <225976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225976/commits/791355e380634b070cc59fe0205d046de56816af
X-GitHub-Login: movefasta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ifcfg/default.nix          | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/ifcfg/default.nix

diff --git a/pkgs/development/python-modules/ifcfg/default.nix b/pkgs/development/python-modules/ifcfg/default.nix
new file mode 100644
index 000000000000..4e5556b3abbd
--- /dev/null
+++ b/pkgs/development/python-modules/ifcfg/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, fetchFromGitHub
+, buildPythonPackage
+, iproute2
+, mock
+, nose
+}:
+
+buildPythonPackage rec{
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
+  nativeCheckInputs = [ iproute2 ];
+
+  checkInputs = [ nose mock ];
+
+  pythonImportsCheck = [ "ifcfg" ];
+
+  meta = with lib; {
+    description = "A library for parsing ifconfig and ipconfig output";
+    homepage = "https://github.com/ftao/python-ifcfg";
+    license = licenses.bsd3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ movefasta ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3911f78be3f3..f53fc215904a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4658,6 +4658,8 @@ self: super: with self; {
 
   ifconfig-parser = callPackage ../development/python-modules/ifconfig-parser { };
 
+  ifcfg = callPackage ../development/python-modules/ifcfg { };
+
   ifcopenshell = callPackage ../development/python-modules/ifcopenshell { };
 
   ignite = callPackage ../development/python-modules/ignite { };
