From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] eiwd: move to pkgs/by-name
Date: Tue, 03 Jan 2023 04:56:53 +0000
Message-ID: <208844.patch.66eb36fa2789@nixpkgs.nixlore.dev>
In-Reply-To: <208844@nixpkgs.nixlore.dev>
References: <208844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208844/commits/66eb36fa2789f05472732e5be78cd03ecaebd229
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ei/eiwd/package.nix        | 85 +++++++++++++++++++++++++
 pkgs/os-specific/linux/eiwd/default.nix | 85 -------------------------
 pkgs/top-level/all-packages.nix         |  2 -
 3 files changed, 85 insertions(+), 87 deletions(-)
 create mode 100644 pkgs/by-name/ei/eiwd/package.nix
 delete mode 100644 pkgs/os-specific/linux/eiwd/default.nix

diff --git a/pkgs/by-name/ei/eiwd/package.nix b/pkgs/by-name/ei/eiwd/package.nix
new file mode 100644
index 000000000000..03df45d9ce7c
--- /dev/null
+++ b/pkgs/by-name/ei/eiwd/package.nix
@@ -0,0 +1,85 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, autoreconfHook
+, pkg-config
+, python3Packages  # for tests
+, openssl          # for tests
+, enableManpages ? true
+, docutils         # for manpages
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "eiwd";
+  version = "2.8-1";
+
+  src = fetchFromGitHub {
+    owner = "illiliti";
+    repo = "eiwd";
+    rev = finalAttrs.version;
+    hash = "sha256-SD/RJFuGBwFT4G73f93VrWO/6mGKQxjVhmNrpKRA/WY=";
+    fetchSubmodules = true;
+  };
+
+  outputs = [
+    "out" "doc"
+  ] ++ lib.optionals enableManpages [
+    "man"
+  ] ++ lib.optionals finalAttrs.doCheck [
+    "test"
+  ];
+
+  postUnpack = ''
+    patchShebangs .
+  '';
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ] ++ lib.optionals enableManpages [
+    docutils    # only for the man pages
+  ];
+
+  buildInputs = [ ];
+
+  checkInputs = [
+    python3Packages.python
+    (lib.getBin openssl)
+  ];
+
+  configureFlags = [
+    "--disable-dbus"
+  ] ++ lib.optionals (!enableManpages) [
+    "--disable-manual-pages"
+  ];
+
+  enableParallelBuilding = true;
+
+  # override this to false if you don't want to build python3
+  doCheck = stdenv.hostPlatform == stdenv.buildPlatform;
+
+  # prevent the `install-data-local` Makefile rule from running;
+  # all it does is attempt to `mkdir` the `localstatedir`.
+  preInstall = ''
+    mkdir install-data-local
+    substituteInPlace Makefile --replace \
+      '$(MKDIR_P) -m 700 $(DESTDIR)$(daemon_storagedir)' \
+      'true'
+  '';
+
+  postInstall = ''
+    mkdir -p $doc/share/doc
+    cp -a doc $doc/share/doc/iwd
+    cp -a README AUTHORS TODO $doc/share/doc/iwd
+  '' + lib.optionalString finalAttrs.doCheck ''
+    mkdir -p $test/bin
+    cp -a test/* $test/bin/
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/illiliti/eiwd/";
+    description = "Fork of iwd (wifi daemon) which does not require dbus";
+    license = licenses.lgpl21Plus;
+    platforms = platforms.linux;
+  };
+})
diff --git a/pkgs/os-specific/linux/eiwd/default.nix b/pkgs/os-specific/linux/eiwd/default.nix
deleted file mode 100644
index 03df45d9ce7c..000000000000
--- a/pkgs/os-specific/linux/eiwd/default.nix
+++ /dev/null
@@ -1,85 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, autoreconfHook
-, pkg-config
-, python3Packages  # for tests
-, openssl          # for tests
-, enableManpages ? true
-, docutils         # for manpages
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "eiwd";
-  version = "2.8-1";
-
-  src = fetchFromGitHub {
-    owner = "illiliti";
-    repo = "eiwd";
-    rev = finalAttrs.version;
-    hash = "sha256-SD/RJFuGBwFT4G73f93VrWO/6mGKQxjVhmNrpKRA/WY=";
-    fetchSubmodules = true;
-  };
-
-  outputs = [
-    "out" "doc"
-  ] ++ lib.optionals enableManpages [
-    "man"
-  ] ++ lib.optionals finalAttrs.doCheck [
-    "test"
-  ];
-
-  postUnpack = ''
-    patchShebangs .
-  '';
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ] ++ lib.optionals enableManpages [
-    docutils    # only for the man pages
-  ];
-
-  buildInputs = [ ];
-
-  checkInputs = [
-    python3Packages.python
-    (lib.getBin openssl)
-  ];
-
-  configureFlags = [
-    "--disable-dbus"
-  ] ++ lib.optionals (!enableManpages) [
-    "--disable-manual-pages"
-  ];
-
-  enableParallelBuilding = true;
-
-  # override this to false if you don't want to build python3
-  doCheck = stdenv.hostPlatform == stdenv.buildPlatform;
-
-  # prevent the `install-data-local` Makefile rule from running;
-  # all it does is attempt to `mkdir` the `localstatedir`.
-  preInstall = ''
-    mkdir install-data-local
-    substituteInPlace Makefile --replace \
-      '$(MKDIR_P) -m 700 $(DESTDIR)$(daemon_storagedir)' \
-      'true'
-  '';
-
-  postInstall = ''
-    mkdir -p $doc/share/doc
-    cp -a doc $doc/share/doc/iwd
-    cp -a README AUTHORS TODO $doc/share/doc/iwd
-  '' + lib.optionalString finalAttrs.doCheck ''
-    mkdir -p $test/bin
-    cp -a test/* $test/bin/
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/illiliti/eiwd/";
-    description = "Fork of iwd (wifi daemon) which does not require dbus";
-    license = licenses.lgpl21Plus;
-    platforms = platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6383c79b19fd..7d9a91929d27 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27985,8 +27985,6 @@ with pkgs;
 
   iwd = callPackage ../os-specific/linux/iwd { };
 
-  eiwd = callPackage ../os-specific/linux/eiwd { };
-
   jool-cli = callPackage ../os-specific/linux/jool/cli.nix { };
 
   juju = callPackage ../applications/networking/juju { };
