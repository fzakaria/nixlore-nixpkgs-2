From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/46] pyxattr: enable build for darwin hosts
Date: Mon, 15 May 2023 13:31:37 +0000
Message-ID: <232046.patch.4aeba8ddebcd@nixpkgs.nixlore.dev>
In-Reply-To: <232046@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046/commits/4aeba8ddebcd3c4ec357f10823a1d1c6bb9164e7
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyxattr/default.nix        | 35 ++++++++++---------
 1 file changed, 19 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/pyxattr/default.nix b/pkgs/development/python-modules/pyxattr/default.nix
index 7e1676dafa63..ab7abe1c32ce 100644
--- a/pkgs/development/python-modules/pyxattr/default.nix
+++ b/pkgs/development/python-modules/pyxattr/default.nix
@@ -1,25 +1,28 @@
-{ lib
-, pkgs
+{ buildPythonPackage
 , fetchPypi
-, buildPythonPackage
+, lib
+, pkgs
+, stdenv
 }:
 
 buildPythonPackage rec {
-    pname = "pyxattr";
-    version = "0.8.1";
+  pname = "pyxattr";
+  version = "0.8.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-SMV47PjqC9Q1GxdSRw4wGpCjdhx8IfAPlT3PbW+m7lo=";
+  };
 
-    src = fetchPypi {
-      inherit pname version;
-      hash = "sha256-SMV47PjqC9Q1GxdSRw4wGpCjdhx8IfAPlT3PbW+m7lo=";
-    };
+  # IOError: [Errno 95] Operation not supported (expected)
+  doCheck = false;
 
-    # IOError: [Errno 95] Operation not supported (expected)
-    doCheck = false;
+  hardeningDisable = lib.optionals stdenv.isDarwin [ "strictoverflow" ];
 
-    buildInputs = with pkgs; [ attr ];
+  buildInputs = [ ] ++ lib.optionals stdenv.isLinux (with pkgs; [ attr ]);
 
-    meta = with lib; {
-      description = "A Python extension module which gives access to the extended attributes for filesystem objects available in some operating systems";
-      license = licenses.lgpl21Plus;
-    };
+  meta = with lib; {
+    description = "A Python extension module which gives access to the extended attributes for filesystem objects available in some operating systems";
+    license = licenses.lgpl21Plus;
+  };
 }
