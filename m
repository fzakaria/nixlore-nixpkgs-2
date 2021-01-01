From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] samba4: Properly use Python 3 and fix PYTHONPATH
Date: Fri, 01 Jan 2021 22:48:43 +0000
Message-ID: <108177.patch.f83f2b6390c5@nixpkgs.nixlore.dev>
In-Reply-To: <108177@nixpkgs.nixlore.dev>
References: <108177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108177/commits/f83f2b6390c5a1a24169266594bc659cb59cdc89
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some tools (especially AD tools) don't work without dnspython and tdb.
This change adds them to $PYTHONPATH.

Also this PR fixes the ugly Python 3 override.

To test this, it's not enough to just build the package, but you should
rather try a tool (like samba_dnsupdate) which is built on Python. If it
does not return an ImportError, this change worked.
---
 pkgs/servers/samba/4.x.nix      | 10 ++++++++--
 pkgs/top-level/all-packages.nix |  1 -
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
index 164604242d86..c9f1e3d5be48 100644
--- a/pkgs/servers/samba/4.x.nix
+++ b/pkgs/servers/samba/4.x.nix
@@ -1,6 +1,6 @@
 { stdenv
 , fetchurl
-, python
+, python3
 , pkgconfig
 , bison
 , flex
@@ -79,7 +79,8 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    python
+    python3
+    python3.pkgs.wrapPython
     readline
     popt
     dbus
@@ -103,6 +104,8 @@ stdenv.mkDerivation rec {
     ++ optional enableAcl acl
     ++ optional enablePam pam;
 
+  pythonPath = [ python3.pkgs.dnspython tdb ];
+
   postPatch = ''
     # Removes absolute paths in scripts
     sed -i 's,/sbin/,,g' ctdb/config/functions
@@ -147,6 +150,9 @@ stdenv.mkDerivation rec {
     patchelf --shrink-rpath "\$BIN";
     EOF
     find $out -type f -name \*.so -exec $SHELL -c "$SCRIPT" \;
+
+    # Fix PYTHONPATH for some tools
+    wrapPythonPrograms
   '';
 
   passthru = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8f306a3246ce..80332b9dfe58 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17813,7 +17813,6 @@ in
 
   samba4 = callPackage ../servers/samba/4.x.nix {
     rpcgen = netbsd.rpcgen;
-    python = python3;
   };
 
   samba = samba4;
