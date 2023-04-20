From: "Et7f3" <cadeaudeelie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.pybeam: init at 0.7
Date: Thu, 20 Apr 2023 20:38:20 +0000
Message-ID: <227334.patch.39995e491566@nixpkgs.nixlore.dev>
In-Reply-To: <227334@nixpkgs.nixlore.dev>
References: <227334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227334/commits/39995e491566f76b9004aaab18372b70e4ef7dee
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pybeam/default.nix         | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/pybeam/default.nix

diff --git a/pkgs/development/python-modules/pybeam/default.nix b/pkgs/development/python-modules/pybeam/default.nix
new file mode 100644
index 000000000000..536b87b56753
--- /dev/null
+++ b/pkgs/development/python-modules/pybeam/default.nix
@@ -0,0 +1,34 @@
+{ buildPythonPackage
+, construct
+, fetchFromGitHub
+, lib
+, six
+}:
+
+buildPythonPackage rec {
+  pname = "pybeam";
+  version = "0.7";
+
+  src = fetchFromGitHub {
+    owner = "matwey";
+    repo = pname;
+    rev = version;
+    hash = "sha256-Wmo4RlHpzVsmytidF9/YIeSlWy0P3zkG28ZUp9w5ieQ=";
+  };
+
+  propagatedBuildInputs = [
+    construct
+    six
+  ];
+
+  meta = with lib; {
+    # metadata from https://rpmfind.net/linux/RPM/fedora/devel/rawhide/x86_64/r/rpmlint-2.4.0-4.fc38.noarch.html
+    description = "Python module to parse Erlang BEAM files";
+    homepage = "https://github.com/matwey/pybeam";
+    downloadPage = "https://github.com/matwey/pybeam/releases";
+    license = licenses.mit;
+    maintainers = [];
+    platforms = platforms.unix;
+    sourceProvenance = with sourceTypes; [ fromSource ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7fef6b0d2445..95587911da54 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8218,6 +8218,8 @@ self: super: with self; {
 
   pybase64 = callPackage ../development/python-modules/pybase64 { };
 
+  pybeam = callPackage ../development/python-modules/pybeam { };
+
   pybids = callPackage ../development/python-modules/pybids { };
 
   pybigwig = callPackage ../development/python-modules/pybigwig { };
