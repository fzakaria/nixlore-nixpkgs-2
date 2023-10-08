From: "spacefrogg" <spacefrogg-git@spacefrogg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] goredo: Move to pkgs/by-name
Date: Sun, 08 Oct 2023 18:51:07 +0000
Message-ID: <259824.patch.9870f4d6f5b5@nixpkgs.nixlore.dev>
In-Reply-To: <259824@nixpkgs.nixlore.dev>
References: <259824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259824/commits/9870f4d6f5b50c55cfe77bd80b0588eb0d93903f
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goredo/fix-tests.diff         | 42 +++++++++++++
 pkgs/by-name/go/goredo/package.nix            | 59 +++++++++++++++++++
 .../tools/build-managers/goredo/default.nix   | 59 -------------------
 .../build-managers/goredo/fix-tests.diff      | 42 -------------
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 101 insertions(+), 103 deletions(-)
 create mode 100644 pkgs/by-name/go/goredo/fix-tests.diff
 create mode 100644 pkgs/by-name/go/goredo/package.nix
 delete mode 100644 pkgs/development/tools/build-managers/goredo/default.nix
 delete mode 100644 pkgs/development/tools/build-managers/goredo/fix-tests.diff

diff --git a/pkgs/by-name/go/goredo/fix-tests.diff b/pkgs/by-name/go/goredo/fix-tests.diff
new file mode 100644
index 000000000000..22b9c8f74385
--- /dev/null
+++ b/pkgs/by-name/go/goredo/fix-tests.diff
@@ -0,0 +1,42 @@
+diff '--color=auto' -ru goredo-2.0.0/t/goredo-chmoding.t goredo-2.0.0.new/t/goredo-chmoding.t
+--- goredo-2.0.0/t/goredo-chmoding.t	2023-10-08 18:50:45.000000000 +0200
++++ goredo-2.0.0.new/t/goredo-chmoding.t	2023-10-08 20:23:54.862618888 +0200
+@@ -8,7 +8,7 @@
+ echo echo ok > foo.do
+ redo foo
+ test_expect_success "foo is non executable" '[ ! -x foo ]'
+-inode0=`stat -f %i foo`
++inode0=`stat -c %i foo`
+ 
+ cat > foo.do <<EOF
+ echo ok > \$3
+@@ -16,7 +16,7 @@
+ EOF
+ redo foo
+ test_expect_success "foo is executable" '[ -x foo ]'
+-inode1=`stat -f %i foo`
++inode1=`stat -c %i foo`
+ test_expect_success "foo was not renamed" '[ $inode0 = $inode1 ]'
+ 
+ test_done
+diff '--color=auto' -ru goredo-2.0.0/t/goredo-double-consideration.t goredo-2.0.0.new/t/goredo-double-consideration.t
+--- goredo-2.0.0/t/goredo-double-consideration.t	2023-10-08 18:50:45.000000000 +0200
++++ goredo-2.0.0.new/t/goredo-double-consideration.t	2023-10-08 20:19:29.213465244 +0200
+@@ -17,7 +17,7 @@
+ redo-stamp <"\$3"
+ EOF
+ cat > version.do <<EOF
+-git rev-parse --short HEAD > "\$3"
++echo 012345 > "\$3"
+ redo-always
+ redo-stamp <"\$3"
+ EOF
+diff '--color=auto' -ru goredo-2.0.0/t/redo-sh.tests/clean.do goredo-2.0.0.new/t/redo-sh.tests/clean.do
+--- goredo-2.0.0/t/redo-sh.tests/clean.do	2023-10-08 18:50:45.000000000 +0200
++++ goredo-2.0.0.new/t/redo-sh.tests/clean.do	2023-10-08 20:19:29.213465244 +0200
+@@ -1,4 +1,4 @@
+ for f in * ; do
+     [ -d $f ] || continue
+-    find $f ! -name test -delete
++    find $f ! -name test -delete || true
+ done
diff --git a/pkgs/by-name/go/goredo/package.nix b/pkgs/by-name/go/goredo/package.nix
new file mode 100644
index 000000000000..41048f0dd142
--- /dev/null
+++ b/pkgs/by-name/go/goredo/package.nix
@@ -0,0 +1,59 @@
+{ buildGoModule
+, fetchurl
+, lib
+, zstd
+, sharness
+, python3
+, perl
+}:
+
+buildGoModule rec {
+  pname = "goredo";
+  version = "2.1.0";
+
+  src = fetchurl {
+    url = "http://www.goredo.cypherpunks.ru/download/${pname}-${version}.tar.zst";
+    hash = "sha256-ithb4giKOA0egl3Cuz8Jz03BwJ7TSWun8O8oYVrrETc=";
+  };
+
+  patches = [ ./fix-tests.diff ];
+
+  nativeBuildInputs = [ zstd ];
+
+  nativeCheckInputs = lib.optionals doCheck [ python3 perl ];
+
+  inherit (sharness) SHARNESS_TEST_SRCDIR;
+
+  vendorHash = null;
+
+  modRoot = "./src";
+  subPackages = [ "." ];
+
+  postBuild = ''
+    ( cd $GOPATH/bin; ./goredo -symlinks )
+    cd ..
+  '';
+
+  doCheck = true;
+  checkPhase = ''
+    runHook preCheck
+    export PATH=$GOPATH/bin:$PATH
+    (cd t; prove -f .)
+    runHook postCheck
+  '';
+
+  postInstall = ''
+    mkdir -p "$out/share/info"
+    cp goredo.info "$out/share/info"
+  '';
+
+  outputs = [ "out" "info" ];
+
+  meta = with lib; {
+    outputsToInstall = [ "out" ];
+    description = "djb's redo, a system for building files from source files. Written in Go";
+    homepage = "https://www.goredo.cypherpunks.ru";
+    license = licenses.gpl3;
+    maintainers = [ maintainers.spacefrogg ];
+  };
+}
diff --git a/pkgs/development/tools/build-managers/goredo/default.nix b/pkgs/development/tools/build-managers/goredo/default.nix
deleted file mode 100644
index 41048f0dd142..000000000000
--- a/pkgs/development/tools/build-managers/goredo/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{ buildGoModule
-, fetchurl
-, lib
-, zstd
-, sharness
-, python3
-, perl
-}:
-
-buildGoModule rec {
-  pname = "goredo";
-  version = "2.1.0";
-
-  src = fetchurl {
-    url = "http://www.goredo.cypherpunks.ru/download/${pname}-${version}.tar.zst";
-    hash = "sha256-ithb4giKOA0egl3Cuz8Jz03BwJ7TSWun8O8oYVrrETc=";
-  };
-
-  patches = [ ./fix-tests.diff ];
-
-  nativeBuildInputs = [ zstd ];
-
-  nativeCheckInputs = lib.optionals doCheck [ python3 perl ];
-
-  inherit (sharness) SHARNESS_TEST_SRCDIR;
-
-  vendorHash = null;
-
-  modRoot = "./src";
-  subPackages = [ "." ];
-
-  postBuild = ''
-    ( cd $GOPATH/bin; ./goredo -symlinks )
-    cd ..
-  '';
-
-  doCheck = true;
-  checkPhase = ''
-    runHook preCheck
-    export PATH=$GOPATH/bin:$PATH
-    (cd t; prove -f .)
-    runHook postCheck
-  '';
-
-  postInstall = ''
-    mkdir -p "$out/share/info"
-    cp goredo.info "$out/share/info"
-  '';
-
-  outputs = [ "out" "info" ];
-
-  meta = with lib; {
-    outputsToInstall = [ "out" ];
-    description = "djb's redo, a system for building files from source files. Written in Go";
-    homepage = "https://www.goredo.cypherpunks.ru";
-    license = licenses.gpl3;
-    maintainers = [ maintainers.spacefrogg ];
-  };
-}
diff --git a/pkgs/development/tools/build-managers/goredo/fix-tests.diff b/pkgs/development/tools/build-managers/goredo/fix-tests.diff
deleted file mode 100644
index 22b9c8f74385..000000000000
--- a/pkgs/development/tools/build-managers/goredo/fix-tests.diff
+++ /dev/null
@@ -1,42 +0,0 @@
-diff '--color=auto' -ru goredo-2.0.0/t/goredo-chmoding.t goredo-2.0.0.new/t/goredo-chmoding.t
---- goredo-2.0.0/t/goredo-chmoding.t	2023-10-08 18:50:45.000000000 +0200
-+++ goredo-2.0.0.new/t/goredo-chmoding.t	2023-10-08 20:23:54.862618888 +0200
-@@ -8,7 +8,7 @@
- echo echo ok > foo.do
- redo foo
- test_expect_success "foo is non executable" '[ ! -x foo ]'
--inode0=`stat -f %i foo`
-+inode0=`stat -c %i foo`
- 
- cat > foo.do <<EOF
- echo ok > \$3
-@@ -16,7 +16,7 @@
- EOF
- redo foo
- test_expect_success "foo is executable" '[ -x foo ]'
--inode1=`stat -f %i foo`
-+inode1=`stat -c %i foo`
- test_expect_success "foo was not renamed" '[ $inode0 = $inode1 ]'
- 
- test_done
-diff '--color=auto' -ru goredo-2.0.0/t/goredo-double-consideration.t goredo-2.0.0.new/t/goredo-double-consideration.t
---- goredo-2.0.0/t/goredo-double-consideration.t	2023-10-08 18:50:45.000000000 +0200
-+++ goredo-2.0.0.new/t/goredo-double-consideration.t	2023-10-08 20:19:29.213465244 +0200
-@@ -17,7 +17,7 @@
- redo-stamp <"\$3"
- EOF
- cat > version.do <<EOF
--git rev-parse --short HEAD > "\$3"
-+echo 012345 > "\$3"
- redo-always
- redo-stamp <"\$3"
- EOF
-diff '--color=auto' -ru goredo-2.0.0/t/redo-sh.tests/clean.do goredo-2.0.0.new/t/redo-sh.tests/clean.do
---- goredo-2.0.0/t/redo-sh.tests/clean.do	2023-10-08 18:50:45.000000000 +0200
-+++ goredo-2.0.0.new/t/redo-sh.tests/clean.do	2023-10-08 20:19:29.213465244 +0200
-@@ -1,4 +1,4 @@
- for f in * ; do
-     [ -d $f ] || continue
--    find $f ! -name test -delete
-+    find $f ! -name test -delete || true
- done
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c527c613c979..9125ddc11acc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19514,8 +19514,6 @@ with pkgs;
 
   gopatch = callPackage ../development/tools/misc/gopatch { };
 
-  goredo = callPackage ../development/tools/build-managers/goredo { };
-
   gotify-server = callPackage ../servers/gotify { };
 
   gotty = callPackage ../servers/gotty { };
