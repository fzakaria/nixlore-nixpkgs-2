From: "haras" <social@hrvojej.anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/32] pyreadline3
Date: Sat, 14 Oct 2023 00:13:43 +0000
Message-ID: <260968.patch.ef6d3d825470@nixpkgs.nixlore.dev>
In-Reply-To: <260968@nixpkgs.nixlore.dev>
References: <260968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260968/commits/ef6d3d825470746d0d862077db03f54c901833eb
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyreadline3/default.nix       | 16 ++++++++++++++++
 pkgs/top-level/python-packages.nix               |  2 ++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyreadline3/default.nix

diff --git a/pkgs/development/python-modules/pyreadline3/default.nix b/pkgs/development/python-modules/pyreadline3/default.nix
new file mode 100644
index 000000000000..4b83dbd06812
--- /dev/null
+++ b/pkgs/development/python-modules/pyreadline3/default.nix
@@ -0,0 +1,16 @@
+{ buildPythonPackage, fetchPypi }:
+
+buildPythonPackage rec {
+  pname = "pyreadline3";
+  version = "3.4.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1bkv3zrfzmhbsd38dslsydi0arnc50gzrkhp76vk5fiii9xiygbg";
+  };
+
+  # TODO FIXME
+  doCheck = false;
+
+  meta = { };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 36114942370e..f47699626e98 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10855,6 +10855,8 @@ self: super: with self; {
     inherit (pkgs.darwin) libiconv;
   };
 
+  pyreadline3 = callPackage ../development/python-modules/pyreadline3 { };
+
   pyrealsense2 = toPythonModule (pkgs.librealsense.override {
     enablePython = true;
     pythonPackages = self;
