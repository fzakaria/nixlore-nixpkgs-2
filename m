From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pypy: fix missing LDCXXSHARED in sysconfig.get_config_vars()
Date: Wed, 28 Jun 2023 08:35:31 +0000
Message-ID: <240300.patch.d1c0b8fd49ad@nixpkgs.nixlore.dev>
In-Reply-To: <240300@nixpkgs.nixlore.dev>
References: <240300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240300/commits/d1c0b8fd49ada1434a285b1965ffc6f1457da78c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

leading to a type error when compiling Pillow:
TypeError: unsupported operand type(s) for +: 'NoneType' and 'str'

Co-authored-by: Sophie Tauchert <1221984+999eagle@users.noreply.github.com>
---
 .../development/interpreters/python/pypy/default.nix |  3 +++
 .../python/pypy/sysconfig-config-vars.patch          | 12 ++++++++++++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/development/interpreters/python/pypy/sysconfig-config-vars.patch

diff --git a/pkgs/development/interpreters/python/pypy/default.nix b/pkgs/development/interpreters/python/pypy/default.nix
index 84af77bade9e..5f8d80037c9d 100644
--- a/pkgs/development/interpreters/python/pypy/default.nix
+++ b/pkgs/development/interpreters/python/pypy/default.nix
@@ -87,6 +87,9 @@ in with passthru; stdenv.mkDerivation rec {
       src = ./sqlite_paths.patch;
       inherit (sqlite) out dev;
     })
+  ] ++ lib.optionals isPy3k [
+    # add missing LDCXXSHARED to sysconfig.get_config_vars() to prevent type errors when compiling eg. Pillow
+    ./sysconfig-config-vars.patch
   ];
 
   postPatch = ''
diff --git a/pkgs/development/interpreters/python/pypy/sysconfig-config-vars.patch b/pkgs/development/interpreters/python/pypy/sysconfig-config-vars.patch
new file mode 100644
index 000000000000..bd8ab1c25efe
--- /dev/null
+++ b/pkgs/development/interpreters/python/pypy/sysconfig-config-vars.patch
@@ -0,0 +1,12 @@
+diff --git a/lib_pypy/_sysconfigdata.py b/lib_pypy/_sysconfigdata.py
+index d784211..5cc4d66 100644
+--- a/lib_pypy/_sysconfigdata.py
++++ b/lib_pypy/_sysconfigdata.py
+@@ -26,6 +26,7 @@
+     'CCSHARED': "-fPIC",
+     'LDFLAGS': "-Wl,-Bsymbolic-functions",
+     'LDSHARED': "cc -pthread -shared -Wl,-Bsymbolic-functions",
++    'LDCXXSHARED': "c++ -shared",
+     'EXT_SUFFIX': so_ext,
+     'SHLIB_SUFFIX': ".so",
+     'AR': "ar",
