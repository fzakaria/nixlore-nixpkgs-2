From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pypy: cleanup install layout, fix sysconfig paths
Date: Wed, 28 Jun 2023 08:39:47 +0000
Message-ID: <240301.patch.4500a65b91f6@nixpkgs.nixlore.dev>
In-Reply-To: <240301@nixpkgs.nixlore.dev>
References: <240301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240301/commits/4500a65b91f665cfdf346d7e5be2b2e4c7a4798d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sophie Tauchert <1221984+999eagle@users.noreply.github.com>
---
 .../interpreters/python/pypy/default.nix      | 24 ++++++++++++-------
 .../python/pypy/site-prefix.patch             | 15 ++++++++++++
 .../python/pypy/sysconfig-paths.patch         | 17 +++++++++++++
 3 files changed, 47 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/development/interpreters/python/pypy/site-prefix.patch
 create mode 100644 pkgs/development/interpreters/python/pypy/sysconfig-paths.patch

diff --git a/pkgs/development/interpreters/python/pypy/default.nix b/pkgs/development/interpreters/python/pypy/default.nix
index 795bceede768..14d44a73684a 100644
--- a/pkgs/development/interpreters/python/pypy/default.nix
+++ b/pkgs/development/interpreters/python/pypy/default.nix
@@ -89,6 +89,11 @@ in with passthru; stdenv.mkDerivation rec {
       src = ./sqlite_paths.patch;
       inherit (sqlite) out dev;
     })
+  ] ++ lib.optionals isPy3k [
+    # fix sitepackages detection adding prefix twice
+    ./site-prefix.patch
+    # fix paths to our site-packages and similar
+    ./sysconfig-paths.patch
   ];
 
   postPatch = ''
@@ -113,16 +118,17 @@ in with passthru; stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/{bin,include,lib,${executable}-c}
+    mkdir -p $out/{bin,include,${if isPy38OrNewer then sitePackages else "lib/${libPrefix}/${sitePackages}"},lib/${libPrefix}/bin}
 
-    cp -R {include,lib_pypy,lib-python,${executable}-c} $out/${executable}-c
+    cp -R {include,lib_pypy,lib-python} $out/lib/${libPrefix}
     cp lib${executable}-c${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/
-    ln -s $out/${executable}-c/${executable}-c $out/bin/${executable}
+    cp -R ${executable}-c $out/lib/${libPrefix}/bin
+    ln -s $out/lib/${libPrefix}/bin/${executable}-c $out/bin/${executable}
     ${lib.optionalString isPy39OrNewer "ln -s $out/bin/${executable} $out/bin/pypy3"}
 
     # other packages expect to find stuff according to libPrefix
-    ln -s $out/${executable}-c/include $out/include/${libPrefix}
-    ln -s $out/${executable}-c/lib-python/${if isPy3k then "3" else pythonVersion} $out/lib/${libPrefix}
+    ln -s $out/lib/${libPrefix}/include/${libPrefix} $out/include/${libPrefix}
+    ln -s $out/lib/${libPrefix}/lib-python/${if isPy3k then "3" else pythonVersion} $out/lib/${libPrefix}
 
     # Include a sitecustomize.py file
     cp ${../sitecustomize.py} $out/${if isPy38OrNewer then sitePackages else "lib/${libPrefix}/${sitePackages}"}/sitecustomize.py
@@ -130,12 +136,12 @@ in with passthru; stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  preFixup = lib.optionalString (stdenv.hostPlatform.isDarwin) ''
+  preFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
     install_name_tool -change @rpath/lib${executable}-c.dylib $out/lib/lib${executable}-c.dylib $out/bin/${executable}
   '' + lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
-    mkdir -p $out/${executable}-c/pypy/bin
-    mv $out/bin/${executable} $out/${executable}-c/pypy/bin/${executable}
-    ln -s $out/${executable}-c/pypy/bin/${executable} $out/bin/${executable}
+    mkdir -p $out/lib/${libPrefix}/pypy/bin
+    mv $out/bin/${executable} $out/lib/${libPrefix}/bin/${executable}
+    ln -s $out/lib/${libPrefix}/bin/${executable} $out/bin/${executable}
   '';
 
   setupHook = python-setup-hook sitePackages;
diff --git a/pkgs/development/interpreters/python/pypy/site-prefix.patch b/pkgs/development/interpreters/python/pypy/site-prefix.patch
new file mode 100644
index 000000000000..3b1243df36c4
--- /dev/null
+++ b/pkgs/development/interpreters/python/pypy/site-prefix.patch
@@ -0,0 +1,15 @@
+diff --git a/lib-python/3/site.py b/lib-python/3/site.py
+index 94e8aae..c03947e 100644
+--- a/lib-python/3/site.py
++++ b/lib-python/3/site.py
+@@ -352,9 +352,7 @@ implementation = _get_implementation().lower()
+         ver = sys.version_info
+         if os.sep == '/':
+             for libdir in libdirs:
+-                path = os.path.join(prefix, libdir,
+-                                            f"{implementation}{ver[0]}.{ver[1]}",
+-                                            "site-packages")
++                path = os.path.join(prefix, "site-packages")
+                 sitepackages.append(path)
+         else:
+             sitepackages.append(prefix)
diff --git a/pkgs/development/interpreters/python/pypy/sysconfig-paths.patch b/pkgs/development/interpreters/python/pypy/sysconfig-paths.patch
new file mode 100644
index 000000000000..3377ec2783ec
--- /dev/null
+++ b/pkgs/development/interpreters/python/pypy/sysconfig-paths.patch
@@ -0,0 +1,17 @@
+diff --git a/lib-python/3/sysconfig.py b/lib-python/3/sysconfig.py
+--- a/lib-python/3/sysconfig.py
++++ b/lib-python/3/sysconfig.py
+@@ -25,10 +25,10 @@
+
+ _INSTALL_SCHEMES = {
+     'posix_prefix': {
+-        'stdlib': '{installed_base}/{platlibdir}/{implementation_lower}{py_version_short}',
+-        'platstdlib': '{platbase}/{platlibdir}/{implementation_lower}{py_version_short}',
++        'stdlib': '{installed_base}',
++        'platstdlib': '{platbase}',
+         'purelib': '{base}/lib/{implementation_lower}{py_version_short}/site-packages',
+-        'platlib': '{platbase}/{platlibdir}/{implementation_lower}{py_version_short}/site-packages',
++        'platlib': '{platbase}',
+         'include':
+             '{installed_base}/include/{implementation_lower}{py_version_short}{abiflags}',
+         'platinclude':
