From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python310Packages.roster: init at 0.1.11
Date: Sat, 31 Dec 2022 22:20:45 +0000
Message-ID: <208550.patch.4eb465b86ccc@nixpkgs.nixlore.dev>
In-Reply-To: <208550@nixpkgs.nixlore.dev>
References: <208550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208550/commits/4eb465b86cccc3470ca49e6485a6b34dcf35a1ab
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/roster/default.nix         | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/roster/default.nix

diff --git a/pkgs/development/python-modules/roster/default.nix b/pkgs/development/python-modules/roster/default.nix
new file mode 100644
index 000000000000..d75e4776bd28
--- /dev/null
+++ b/pkgs/development/python-modules/roster/default.nix
@@ -0,0 +1,24 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "roster";
+  version = "0.1.11";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-RnxEB11VSzh8Us3fAlQZxGr02qdMbZAKBX1q1v3sX00=";
+  };
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Python object registers to keep track of your classes, functions and data.";
+    homepage = "https://github.com/tombulled/roster";
+    license = licenses.mit;
+    maintainers = with maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b1ba340964cd..c20e2a4791c8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9953,6 +9953,8 @@ self: super: with self; {
 
   ropper = callPackage ../development/python-modules/ropper { };
 
+  roster = callPackage ../development/python-modules/roster { };
+
   routes = callPackage ../development/python-modules/routes { };
 
   rova = callPackage ../development/python-modules/rova { };
