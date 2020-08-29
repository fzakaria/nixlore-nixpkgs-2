From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dnspython: reintroduce version 1.16.0
Date: Sat, 29 Aug 2020 11:12:45 +0000
Message-ID: <96596.patch.3cf1ff56d333@nixpkgs.nixlore.dev>
In-Reply-To: <96596@nixpkgs.nixlore.dev>
References: <96596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96596/commits/3cf1ff56d333ef0e140b974f4e247afee5ddaddb
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+ fix dnspython license
---
 .../python-modules/dnspython/1.nix            | 21 +++++++++++++++++++
 .../python-modules/dnspython/default.nix      |  5 ++---
 pkgs/top-level/python-packages.nix            |  3 ++-
 3 files changed, 25 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/python-modules/dnspython/1.nix

diff --git a/pkgs/development/python-modules/dnspython/1.nix b/pkgs/development/python-modules/dnspython/1.nix
new file mode 100644
index 000000000000..8143b4d9463b
--- /dev/null
+++ b/pkgs/development/python-modules/dnspython/1.nix
@@ -0,0 +1,21 @@
+{ buildPythonPackage, fetchPypi, lib }:
+
+buildPythonPackage rec {
+  pname = "dnspython";
+  version = "1.16.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    extension = "zip";
+    sha256 = "36c5e8e38d4369a08b6780b7f27d790a292b2b08eea01607865bf0936c558e01";
+  };
+
+  # needs networking for some tests
+  doCheck = false;
+
+  meta = {
+    description = "A DNS toolkit for Python 3.x";
+    homepage = "https://www.dnspython.org";
+    license = lib.licenses.isc;
+  };
+}
diff --git a/pkgs/development/python-modules/dnspython/default.nix b/pkgs/development/python-modules/dnspython/default.nix
index c699638083a9..d90eb04658c1 100644
--- a/pkgs/development/python-modules/dnspython/default.nix
+++ b/pkgs/development/python-modules/dnspython/default.nix
@@ -16,8 +16,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "A DNS toolkit for Python 3.x";
-    homepage = "http://www.dnspython.org";
-    # BSD-like, check http://www.dnspython.org/LICENSE for details
-    license = lib.licenses.free;
+    homepage = "https://www.dnspython.org";
+    license = lib.licenses.isc;
   };
 }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e3148fbaaa4f..4f65ea12b019 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2922,8 +2922,9 @@ in {
 
   dnslib = callPackage ../development/python-modules/dnslib { };
 
+  dnspython1 = callPackage ../development/python-modules/dnspython/1.nix { };
   dnspython = callPackage ../development/python-modules/dnspython { };
-  dns = self.dnspython; # Alias for compatibility, 2017-12-10
+  dns = self.dnspython1; # Alias for compatibility, 2017-12-10
 
   docker = callPackage ../development/python-modules/docker {};
 
