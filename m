From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python310Packages.innertube: init at 2.1.0
Date: Sat, 31 Dec 2022 22:20:43 +0000
Message-ID: <208550.patch.aa06ac861065@nixpkgs.nixlore.dev>
In-Reply-To: <208550@nixpkgs.nixlore.dev>
References: <208550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208550/commits/aa06ac8610651273d6fb47628748657e59868cb5
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/innertube/default.nix      | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/innertube/default.nix

diff --git a/pkgs/development/python-modules/innertube/default.nix b/pkgs/development/python-modules/innertube/default.nix
new file mode 100644
index 000000000000..e61f556e2951
--- /dev/null
+++ b/pkgs/development/python-modules/innertube/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, mediate
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "innertube";
+  version = "2.1.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-uKGioZGs7skHTkbjsu8Ixnq7r3lZuKSum9FTkfSIz3Y=";
+  };
+
+  propagatedBuildInputs = [
+    mediate
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "innertube"
+  ];
+
+
+  meta = with lib; {
+    description = "Python client for Google's private InnerTube API";
+    homepage = "https://github.com/tombulled/innertube";
+    license = licenses.mit;
+    maintainers = with maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ffe12a5c982e..734040a5fc3d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4567,6 +4567,8 @@ self: super: with self; {
 
   inkex = callPackage ../development/python-modules/inkex { };
 
+  innertube = callPackage ../development/python-modules/innertube { };
+
   inotify = callPackage ../development/python-modules/inotify { };
 
   inotify-simple = callPackage ../development/python-modules/inotify-simple { };
