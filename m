From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.clickable: init at 7.4.0
Date: Wed, 15 Jun 2022 08:25:24 +0000
Message-ID: <177731.patch.0002389a4256@nixpkgs.nixlore.dev>
In-Reply-To: <177731@nixpkgs.nixlore.dev>
References: <177731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177731/commits/0002389a42568f6ad9cd2028c9f117a878249c6a
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/clickable/default.nix      | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/clickable/default.nix

diff --git a/pkgs/development/python-modules/clickable/default.nix b/pkgs/development/python-modules/clickable/default.nix
new file mode 100644
index 000000000000..2832805eb191
--- /dev/null
+++ b/pkgs/development/python-modules/clickable/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, requests
+, cookiecutter
+, argcomplete
+, pyyaml
+, jsonschema }:
+
+buildPythonPackage rec {
+  pname = "clickable";
+  version = "7.4.0";
+
+  src = fetchPypi {
+    pname = "clickable-ut";
+    inherit version;
+    sha256 = "sha256-xdRYPOsNX75pSh/IhClIpQ6zfijsKEY3FC5S5tZvEmY=";
+  };
+
+  propagatedBuildInputs = [
+    requests
+    cookiecutter
+    argcomplete
+    pyyaml
+    jsonschema
+  ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://clickable-ut.dev/en/latest/";
+    description = "Compile, build, and deploy Ubuntu Touch click packages all from the command line";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5f19472f754a..6da2820ec689 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1719,6 +1719,8 @@ in {
 
   click = callPackage ../development/python-modules/click { };
 
+  clickable = callPackage ../development/python-modules/clickable { };
+
   clickclick = callPackage ../development/python-modules/clickclick { };
 
   click-completion = callPackage ../development/python-modules/click-completion { };
