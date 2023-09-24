From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] tinywm: migrate to by-name
Date: Sun, 24 Sep 2023 03:28:36 +0000
Message-ID: <257009.patch.430ebdc9fee0@nixpkgs.nixlore.dev>
In-Reply-To: <257009@nixpkgs.nixlore.dev>
References: <257009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257009/commits/430ebdc9fee050aad8459c85a6a73d79873c8fbd
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/tinywm/default.nix        | 65 -------------------
 pkgs/by-name/ti/tinywm/package.nix            | 65 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 65 insertions(+), 67 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/tinywm/default.nix
 create mode 100644 pkgs/by-name/ti/tinywm/package.nix

diff --git a/pkgs/applications/window-managers/tinywm/default.nix b/pkgs/applications/window-managers/tinywm/default.nix
deleted file mode 100644
index 03b6db11c565..000000000000
--- a/pkgs/applications/window-managers/tinywm/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, libX11
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "tinywm";
-  version = "1.1-unstable-2014-04-22";
-
-  src = fetchFromGitHub {
-    owner = "mackstann";
-    repo = "tinywm";
-    rev = "9d05612f41fdb8bc359f1fd9cc930bf16315abb1";
-    hash = "sha256-q2DEMTxIp/nwTBTGEZMHEAqQs99iJwQgimHS0YQj+eg=";
-  };
-
-  buildInputs = [ libX11 ];
-
-  strictDeps = true;
-
-  dontConfigure = true;
-
-  buildPhase = ''
-    runHook preBuild
-
-    $CC -Wall -pedantic -I${libX11}/include tinywm.c -L${libX11}/lib -lX11 -o tinywm
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -dm755 $out/bin $out/share/doc/tinywm-${finalAttrs.version}
-    install -m755 tinywm -t $out/bin/
-    # The annotated source code is a piece of documentation
-    install -m644 annotated.c README -t $out/share/doc/tinywm-${finalAttrs.version}
-
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "http://incise.org/tinywm.html";
-    description = "A tiny window manager for X11";
-    longDescription = ''
-      TinyWM is a tiny window manager that I created as an exercise in
-      minimalism. It is also maybe helpful in learning some of the very basics
-      of creating a window manager. It is only around 50 lines of C. There is
-      also a Python version using python-xlib.
-
-      It lets you do four basic things:
-
-      - Move windows interactively with Alt+Button1 drag (left mouse button)
-      - Resize windows interactively with Alt+Button3 drag (right mouse button)
-      - Raise windows with Alt+F1 (not high on usability I know, but I needed a
-        keybinding in there somewhere)
-      - Focus windows with the mouse pointer (X does this on its own)
-    '';
-    license = lib.licenses.publicDomain;
-    mainProgram = "tinywm";
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-    inherit (libX11.meta) platforms;
-  };
-})
diff --git a/pkgs/by-name/ti/tinywm/package.nix b/pkgs/by-name/ti/tinywm/package.nix
new file mode 100644
index 000000000000..03b6db11c565
--- /dev/null
+++ b/pkgs/by-name/ti/tinywm/package.nix
@@ -0,0 +1,65 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, libX11
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tinywm";
+  version = "1.1-unstable-2014-04-22";
+
+  src = fetchFromGitHub {
+    owner = "mackstann";
+    repo = "tinywm";
+    rev = "9d05612f41fdb8bc359f1fd9cc930bf16315abb1";
+    hash = "sha256-q2DEMTxIp/nwTBTGEZMHEAqQs99iJwQgimHS0YQj+eg=";
+  };
+
+  buildInputs = [ libX11 ];
+
+  strictDeps = true;
+
+  dontConfigure = true;
+
+  buildPhase = ''
+    runHook preBuild
+
+    $CC -Wall -pedantic -I${libX11}/include tinywm.c -L${libX11}/lib -lX11 -o tinywm
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -dm755 $out/bin $out/share/doc/tinywm-${finalAttrs.version}
+    install -m755 tinywm -t $out/bin/
+    # The annotated source code is a piece of documentation
+    install -m644 annotated.c README -t $out/share/doc/tinywm-${finalAttrs.version}
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "http://incise.org/tinywm.html";
+    description = "A tiny window manager for X11";
+    longDescription = ''
+      TinyWM is a tiny window manager that I created as an exercise in
+      minimalism. It is also maybe helpful in learning some of the very basics
+      of creating a window manager. It is only around 50 lines of C. There is
+      also a Python version using python-xlib.
+
+      It lets you do four basic things:
+
+      - Move windows interactively with Alt+Button1 drag (left mouse button)
+      - Resize windows interactively with Alt+Button3 drag (right mouse button)
+      - Raise windows with Alt+F1 (not high on usability I know, but I needed a
+        keybinding in there somewhere)
+      - Focus windows with the mouse pointer (X does this on its own)
+    '';
+    license = lib.licenses.publicDomain;
+    mainProgram = "tinywm";
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    inherit (libX11.meta) platforms;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0861e70ac2b8..b5c26979a5ec 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36162,8 +36162,6 @@ with pkgs;
 
   tinywl = callPackage ../applications/window-managers/tinywl { };
 
-  tinywm = callPackage ../applications/window-managers/tinywm { };
-
   tree-from-tags = callPackage ../applications/audio/tree-from-tags { };
 
   tdrop = callPackage ../applications/misc/tdrop { };
