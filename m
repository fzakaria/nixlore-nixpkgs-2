From: "Aaron Bieber" <aaron@bolddaemon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] pythonPackages.cachew: init at 0.11.0
Date: Wed, 08 Feb 2023 01:38:31 +0000
Message-ID: <215228.patch.1d25b06da77f@nixpkgs.nixlore.dev>
In-Reply-To: <215228@nixpkgs.nixlore.dev>
References: <215228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215228/commits/1d25b06da77f48be0a5990852d2aeac84a8b7244
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cachew/default.nix         | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/cachew/default.nix

diff --git a/pkgs/development/python-modules/cachew/default.nix b/pkgs/development/python-modules/cachew/default.nix
new file mode 100644
index 000000000000..680ce827edc9
--- /dev/null
+++ b/pkgs/development/python-modules/cachew/default.nix
@@ -0,0 +1,25 @@
+{ buildPythonPackage, fetchPypi, lib, appdirs, sqlalchemy, setuptools-scm }:
+
+buildPythonPackage rec {
+  pname = "cachew";
+  version = "0.11.0";
+
+  nativeBuildInputs = [ setuptools-scm ];
+
+  propagatedBuildInputs = [ appdirs sqlalchemy ];
+
+  doCheck = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-4qjgvffInKRpKST9xbwwC2+m8h3ups0ZePyJLUU+KhA=";
+  };
+
+  meta = with lib; {
+    description =
+      "Transparent and persistent cache/serialization powered by type hints";
+    homepage = "https://github.com/karlicoss/cachew";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ qbit ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c672707b90ef..92fea0691668 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1513,6 +1513,8 @@ self: super: with self; {
 
   cachetools = callPackage ../development/python-modules/cachetools { };
 
+  cachew = callPackage ../development/python-modules/cachew { };
+
   cachey = callPackage ../development/python-modules/cachey { };
 
   cachy = callPackage ../development/python-modules/cachy { };
