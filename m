From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nsxiv: migrate to by-name
Date: Wed, 11 Oct 2023 22:28:31 +0000
Message-ID: <260546.patch.a51c6c3534ec@nixpkgs.nixlore.dev>
In-Reply-To: <260546@nixpkgs.nixlore.dev>
References: <260546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260546/commits/a51c6c3534ec909e86f729ec49324f43610c79ec
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/nsxiv/default.nix | 67 --------------------
 pkgs/by-name/ns/nsxiv/package.nix            | 67 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +-
 3 files changed, 68 insertions(+), 68 deletions(-)
 delete mode 100644 pkgs/applications/graphics/nsxiv/default.nix
 create mode 100644 pkgs/by-name/ns/nsxiv/package.nix

diff --git a/pkgs/applications/graphics/nsxiv/default.nix b/pkgs/applications/graphics/nsxiv/default.nix
deleted file mode 100644
index 9f9673faa2a3..000000000000
--- a/pkgs/applications/graphics/nsxiv/default.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitea
-, giflib
-, imlib2
-, libXft
-, libexif
-, libwebp
-, libinotify-kqueue
-, conf ? null
-}:
-
-stdenv.mkDerivation rec {
-  pname = "nsxiv";
-  version = "31";
-
-  src = fetchFromGitea {
-    domain = "codeberg.org";
-    owner = "nsxiv";
-    repo = "nsxiv";
-    rev = "v${version}";
-    hash = "sha256-X1ZMr5OADs9GIe/kp/kEqKMMHZMymd58m9+f0SPzn7s=";
-  };
-
-  buildInputs = [
-    giflib
-    imlib2
-    libXft
-    libexif
-    libwebp
-  ] ++ lib.optional stdenv.isDarwin libinotify-kqueue;
-
-  preBuild = lib.optionalString (conf!=null) ''
-    cp ${(builtins.toFile "config.def.h" conf)} config.def.h
-  '';
-
-  NIX_LDFLAGS = lib.optionalString stdenv.isDarwin "-linotify";
-
-  makeFlags = [ "CC:=$(CC)" ];
-
-  installFlags = [ "PREFIX=$(out)" ];
-
-  installTargets = [ "install-all" ];
-
-  meta = with lib; {
-    homepage = "https://nsxiv.codeberg.page/";
-    description = "New Suckless X Image Viewer";
-    longDescription = ''
-      nsxiv is a fork of now unmaintained sxiv with the purpose of being a
-      drop-in replacement of sxiv, maintaining it and adding simple, sensible
-      features, like:
-
-      - Basic image operations, e.g. zooming, panning, rotating
-      - Customizable key and mouse button mappings (in config.h)
-      - Script-ability via key-handler
-      - Thumbnail mode: grid of selectable previews of all images
-      - Ability to cache thumbnails for fast re-loading
-      - Basic support for animated/multi-frame images (GIF/WebP)
-      - Display image information in status bar
-      - Display image name/path in X title
-    '';
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ AndersonTorres sikmir ];
-    platforms = platforms.unix;
-    changelog = "https://codeberg.org/nsxiv/nsxiv/src/tag/${src.rev}/etc/CHANGELOG.md";
-  };
-}
diff --git a/pkgs/by-name/ns/nsxiv/package.nix b/pkgs/by-name/ns/nsxiv/package.nix
new file mode 100644
index 000000000000..9f9673faa2a3
--- /dev/null
+++ b/pkgs/by-name/ns/nsxiv/package.nix
@@ -0,0 +1,67 @@
+{ lib
+, stdenv
+, fetchFromGitea
+, giflib
+, imlib2
+, libXft
+, libexif
+, libwebp
+, libinotify-kqueue
+, conf ? null
+}:
+
+stdenv.mkDerivation rec {
+  pname = "nsxiv";
+  version = "31";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "nsxiv";
+    repo = "nsxiv";
+    rev = "v${version}";
+    hash = "sha256-X1ZMr5OADs9GIe/kp/kEqKMMHZMymd58m9+f0SPzn7s=";
+  };
+
+  buildInputs = [
+    giflib
+    imlib2
+    libXft
+    libexif
+    libwebp
+  ] ++ lib.optional stdenv.isDarwin libinotify-kqueue;
+
+  preBuild = lib.optionalString (conf!=null) ''
+    cp ${(builtins.toFile "config.def.h" conf)} config.def.h
+  '';
+
+  NIX_LDFLAGS = lib.optionalString stdenv.isDarwin "-linotify";
+
+  makeFlags = [ "CC:=$(CC)" ];
+
+  installFlags = [ "PREFIX=$(out)" ];
+
+  installTargets = [ "install-all" ];
+
+  meta = with lib; {
+    homepage = "https://nsxiv.codeberg.page/";
+    description = "New Suckless X Image Viewer";
+    longDescription = ''
+      nsxiv is a fork of now unmaintained sxiv with the purpose of being a
+      drop-in replacement of sxiv, maintaining it and adding simple, sensible
+      features, like:
+
+      - Basic image operations, e.g. zooming, panning, rotating
+      - Customizable key and mouse button mappings (in config.h)
+      - Script-ability via key-handler
+      - Thumbnail mode: grid of selectable previews of all images
+      - Ability to cache thumbnails for fast re-loading
+      - Basic support for animated/multi-frame images (GIF/WebP)
+      - Display image information in status bar
+      - Display image name/path in X title
+    '';
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ AndersonTorres sikmir ];
+    platforms = platforms.unix;
+    changelog = "https://codeberg.org/nsxiv/nsxiv/src/tag/${src.rev}/etc/CHANGELOG.md";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f6bc7953db60..7436938a2b09 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35386,7 +35386,7 @@ with pkgs;
     imlib2 = imlib2Full;
   };
 
-  nsxiv = callPackage ../applications/graphics/nsxiv {
+  nsxiv = callPackage ../by-name/ns/nsxiv/package.nix {
     imlib2 = imlib2Full;
   };
 
