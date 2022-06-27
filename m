From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/24] vifm: move to applications/file-managers
Date: Mon, 27 Jun 2022 03:18:05 +0000
Message-ID: <179279.patch.25bc8d2b18f9@nixpkgs.nixlore.dev>
In-Reply-To: <179279@nixpkgs.nixlore.dev>
References: <179279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179279/commits/25bc8d2b18f960921ea3b5eabb6eb89510c1742e
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../file-managers/vifm/default.nix            | 43 +++++++++++++++++++
 pkgs/applications/misc/vifm/default.nix       | 43 -------------------
 pkgs/top-level/all-packages.nix               |  4 +-
 3 files changed, 45 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/applications/file-managers/vifm/default.nix
 delete mode 100644 pkgs/applications/misc/vifm/default.nix

diff --git a/pkgs/applications/file-managers/vifm/default.nix b/pkgs/applications/file-managers/vifm/default.nix
new file mode 100644
index 000000000000..e3f2e80c47a5
--- /dev/null
+++ b/pkgs/applications/file-managers/vifm/default.nix
@@ -0,0 +1,43 @@
+{ stdenv, fetchurl, makeWrapper
+, pkg-config
+, ncurses, libX11
+, util-linux, file, which, groff
+
+  # adds support for handling removable media (vifm-media). Linux only!
+, mediaSupport ? false, python3 ? null, udisks2 ? null, lib ? null
+}:
+
+let isFullPackage = mediaSupport;
+in stdenv.mkDerivation rec {
+  pname = if isFullPackage then "vifm-full" else "vifm";
+  version = "0.12";
+
+  src = fetchurl {
+    url = "https://github.com/vifm/vifm/releases/download/v${version}/vifm-${version}.tar.bz2";
+    sha256 = "1h5j4y704nciyzg3aaav8sl3r5h9mpwq8f28cj65nnxk6a7n3a9k";
+  };
+
+  nativeBuildInputs = [ pkg-config makeWrapper ];
+  buildInputs = [ ncurses libX11 util-linux file which groff ];
+
+  postFixup = let
+    path = lib.makeBinPath
+      [ udisks2
+        (python3.withPackages (p: [p.dbus-python]))
+      ];
+
+    wrapVifmMedia = "wrapProgram $out/share/vifm/vifm-media --prefix PATH : ${path}";
+  in ''
+    ${if mediaSupport then wrapVifmMedia else ""}
+  '';
+
+  meta = with lib; {
+    description = "A vi-like file manager${if isFullPackage then "; Includes support for optional features" else ""}";
+    maintainers = with maintainers; [ raskin ];
+    platforms = if mediaSupport then platforms.linux else platforms.unix;
+    license = licenses.gpl2;
+    downloadPage = "https://vifm.info/downloads.shtml";
+    homepage = "https://vifm.info/";
+    changelog = "https://github.com/vifm/vifm/blob/v${version}/ChangeLog";
+  };
+}
diff --git a/pkgs/applications/misc/vifm/default.nix b/pkgs/applications/misc/vifm/default.nix
deleted file mode 100644
index e3f2e80c47a5..000000000000
--- a/pkgs/applications/misc/vifm/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{ stdenv, fetchurl, makeWrapper
-, pkg-config
-, ncurses, libX11
-, util-linux, file, which, groff
-
-  # adds support for handling removable media (vifm-media). Linux only!
-, mediaSupport ? false, python3 ? null, udisks2 ? null, lib ? null
-}:
-
-let isFullPackage = mediaSupport;
-in stdenv.mkDerivation rec {
-  pname = if isFullPackage then "vifm-full" else "vifm";
-  version = "0.12";
-
-  src = fetchurl {
-    url = "https://github.com/vifm/vifm/releases/download/v${version}/vifm-${version}.tar.bz2";
-    sha256 = "1h5j4y704nciyzg3aaav8sl3r5h9mpwq8f28cj65nnxk6a7n3a9k";
-  };
-
-  nativeBuildInputs = [ pkg-config makeWrapper ];
-  buildInputs = [ ncurses libX11 util-linux file which groff ];
-
-  postFixup = let
-    path = lib.makeBinPath
-      [ udisks2
-        (python3.withPackages (p: [p.dbus-python]))
-      ];
-
-    wrapVifmMedia = "wrapProgram $out/share/vifm/vifm-media --prefix PATH : ${path}";
-  in ''
-    ${if mediaSupport then wrapVifmMedia else ""}
-  '';
-
-  meta = with lib; {
-    description = "A vi-like file manager${if isFullPackage then "; Includes support for optional features" else ""}";
-    maintainers = with maintainers; [ raskin ];
-    platforms = if mediaSupport then platforms.linux else platforms.unix;
-    license = licenses.gpl2;
-    downloadPage = "https://vifm.info/downloads.shtml";
-    homepage = "https://vifm.info/";
-    changelog = "https://github.com/vifm/vifm/blob/v${version}/ChangeLog";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8e0e78c446a8..df1c692bcc06 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11418,9 +11418,9 @@ with pkgs;
     pythonPackages = python3Packages;
   };
 
-  vifm = callPackage ../applications/misc/vifm { };
+  vifm = callPackage ../applications/file-managers/vifm { };
 
-  vifm-full = callPackage ../applications/misc/vifm {
+  vifm-full = vifm.override {
     mediaSupport = true;
     inherit lib udisks2 python3;
   };
