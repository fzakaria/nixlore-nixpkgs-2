From: "Popa Ioan Alexandru" <alexioanpopa11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] themechanger: init 0.10.0
Date: Sat, 09 Oct 2021 15:59:23 +0000
Message-ID: <141117.patch.b84cbb3e16f5@nixpkgs.nixlore.dev>
In-Reply-To: <141117@nixpkgs.nixlore.dev>
References: <141117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141117/commits/b84cbb3e16f5b79819b5db957f9583121f93bd40
X-GitHub-Login: ALEX11BR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/themechanger/default.nix             | 58 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/applications/misc/themechanger/default.nix

diff --git a/pkgs/applications/misc/themechanger/default.nix b/pkgs/applications/misc/themechanger/default.nix
new file mode 100644
index 000000000000..7246d7b73498
--- /dev/null
+++ b/pkgs/applications/misc/themechanger/default.nix
@@ -0,0 +1,58 @@
+{ lib
+, gobject-introspection
+, meson
+, ninja
+, pkg-config
+, wrapGAppsHook
+, desktop-file-utils
+, glib
+, gtk3
+, python3
+, gsettings-desktop-schemas
+, python3Packages
+, fetchFromGitHub
+}:
+python3Packages.buildPythonApplication rec {
+    pname = "themechanger";
+    version = "0.10.0";
+    format = "other";
+    src = fetchFromGitHub {
+        owner = "ALEX11BR";
+        repo = "ThemeChanger";
+        rev = "v${version}";
+        sha256 = "1v08fypbkwsgb78xam3ij5vrlrf67nb58mv7c7d9d9f7lflb3kwl";
+    };
+    nativeBuildInputs = [
+        gobject-introspection
+        meson
+        ninja
+        pkg-config
+        wrapGAppsHook
+        desktop-file-utils
+        gtk3
+    ];
+    buildInputs = [
+        glib
+        gtk3
+        python3
+        gsettings-desktop-schemas
+    ];
+    propagatedBuildInputs = with python3Packages; [
+        pygobject3
+    ];
+    postPatch = ''
+        patchShebangs postinstall.py
+    '';
+    meta = with lib; {
+        homepage = "https://github.com/ALEX11BR/ThemeChanger";
+        description = "A theme changing utility for Linux, BSDs, and whatnots";
+        longDescription = ''
+            This app is a theme changing utility for Linux, BSDs, and whatnots.
+            It lets the user change GTK 2/3/4, Kvantum, icon and cursor themes, edit GTK CSS with live preview, and set some related options.
+            It also lets the user install icon and widget theme archives.
+        '';
+        maintainers = with maintainers; [ ALEX11BR ];
+        license = licenses.gpl2Plus;
+        platforms = platforms.linux;
+    };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7e05755cea5a..7f984dce9877 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27409,6 +27409,8 @@ in
 
   tev = callPackage ../applications/graphics/tev { };
 
+  themechanger = callPackage ../applications/misc/themechanger { };
+
   thinkingRock = callPackage ../applications/misc/thinking-rock { };
 
   thonny = callPackage ../applications/editors/thonny { };
