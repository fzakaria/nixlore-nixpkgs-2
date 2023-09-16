From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.httptools: use nixpkgs libraries
Date: Sat, 16 Sep 2023 13:16:54 +0000
Message-ID: <255472.patch.c9ed0e5746b1@nixpkgs.nixlore.dev>
In-Reply-To: <255472@nixpkgs.nixlore.dev>
References: <255472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255472/commits/c9ed0e5746b1371c0cbc01970db01279d4116916
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/httptools/default.nix      | 15 +++++++++
 .../httptools/use-nixpkgs-libraries.patch     | 31 +++++++++++++++++++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/httptools/use-nixpkgs-libraries.patch

diff --git a/pkgs/development/python-modules/httptools/default.nix b/pkgs/development/python-modules/httptools/default.nix
index c516267629cd..fb454963413b 100644
--- a/pkgs/development/python-modules/httptools/default.nix
+++ b/pkgs/development/python-modules/httptools/default.nix
@@ -1,7 +1,9 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, pkgs
 , pythonOlder
+, substituteAll
 }:
 
 buildPythonPackage rec {
@@ -16,6 +18,19 @@ buildPythonPackage rec {
     hash = "sha256-n8bkCa04y9aLF3zVFY/EBCx5a4LKiNmex48HvtbGt5Y=";
   };
 
+  patches = [
+    (substituteAll {
+      src = ./use-nixpkgs-libraries.patch;
+      llhttp_include_path = "${lib.getDev pkgs.llhttp}/include";
+      http_parser_include_path = "${lib.getDev pkgs.http-parser}/include";
+    })
+  ];
+
+  buildInputs = [
+    pkgs.http-parser
+    pkgs.llhttp
+  ];
+
   # Tests are not included in pypi tarball
   doCheck = false;
 
diff --git a/pkgs/development/python-modules/httptools/use-nixpkgs-libraries.patch b/pkgs/development/python-modules/httptools/use-nixpkgs-libraries.patch
new file mode 100644
index 000000000000..51e7cf160a86
--- /dev/null
+++ b/pkgs/development/python-modules/httptools/use-nixpkgs-libraries.patch
@@ -0,0 +1,31 @@
+--- a/setup.py
++++ b/setup.py
+@@ -192,21 +192,25 @@ setup(
+     license='MIT',
+     packages=['httptools', 'httptools.parser'],
+     cmdclass={
+-        'build_ext': httptools_build_ext,
++        # 'build_ext': httptools_build_ext,
+     },
+     ext_modules=[
+         Extension(
+             "httptools.parser.parser",
+             sources=[
+-                "httptools/parser/parser.pyx",
++                "httptools/parser/parser.c",
+             ],
++            libraries=["llhttp"],
++            include_dirs=["@llhttp_include_path@"],
+             extra_compile_args=CFLAGS,
+         ),
+         Extension(
+             "httptools.parser.url_parser",
+             sources=[
+-                "httptools/parser/url_parser.pyx",
++                "httptools/parser/url_parser.c",
+             ],
++            libraries=["http_parser"],
++            include_dirs=["@http_parser_include_path@"],
+             extra_compile_args=CFLAGS,
+         ),
+     ],
