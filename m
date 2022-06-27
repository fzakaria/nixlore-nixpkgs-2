From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/24] ranger: move to applications/file-managers
Date: Mon, 27 Jun 2022 03:18:00 +0000
Message-ID: <179279.patch.b9432b63ab36@nixpkgs.nixlore.dev>
In-Reply-To: <179279@nixpkgs.nixlore.dev>
References: <179279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179279/commits/b9432b63ab3696a2db194eed84975d4335ed897e
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../file-managers/ranger/default.nix          | 59 +++++++++++++++++++
 pkgs/applications/misc/ranger/default.nix     | 59 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 60 insertions(+), 60 deletions(-)
 create mode 100644 pkgs/applications/file-managers/ranger/default.nix
 delete mode 100644 pkgs/applications/misc/ranger/default.nix

diff --git a/pkgs/applications/file-managers/ranger/default.nix b/pkgs/applications/file-managers/ranger/default.nix
new file mode 100644
index 000000000000..95f85430ba0b
--- /dev/null
+++ b/pkgs/applications/file-managers/ranger/default.nix
@@ -0,0 +1,59 @@
+{ lib, fetchFromGitHub, python3Packages, file, less, highlight, w3m
+, imagePreviewSupport ? true
+, neoVimSupport ? true
+, improvedEncodingDetection ? true
+, rightToLeftTextSupport ? false
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "ranger";
+  version = "1.9.3";
+
+  src = fetchFromGitHub {
+    owner = "ranger";
+    repo = "ranger";
+    rev = "v${version}";
+    sha256= "1rygfryczanvqxn43lmlkgs04sbqznbvbb9hlbm3h5qgdcl0xlw8";
+  };
+
+  LC_ALL = "en_US.UTF-8";
+
+  checkInputs = with python3Packages; [ pytestCheckHook ];
+  propagatedBuildInputs = [
+    less
+    file
+  ] ++ lib.optionals imagePreviewSupport [ python3Packages.pillow ]
+    ++ lib.optionals neoVimSupport [ python3Packages.pynvim ]
+    ++ lib.optionals improvedEncodingDetection [ python3Packages.chardet ]
+    ++ lib.optionals rightToLeftTextSupport [ python3Packages.python-bidi ];
+
+  preConfigure = ''
+    ${lib.optionalString (highlight != null) ''
+      sed -i -e 's|^\s*highlight\b|${highlight}/bin/highlight|' \
+        ranger/data/scope.sh
+    ''}
+
+    substituteInPlace ranger/__init__.py \
+      --replace "DEFAULT_PAGER = 'less'" "DEFAULT_PAGER = '${lib.getBin less}/bin/less'"
+
+    # give file previews out of the box
+    substituteInPlace ranger/config/rc.conf \
+      --replace /usr/share $out/share \
+      --replace "#set preview_script ~/.config/ranger/scope.sh" "set preview_script $out/share/doc/ranger/config/scope.sh"
+  '' + lib.optionalString imagePreviewSupport ''
+    substituteInPlace ranger/ext/img_display.py \
+      --replace /usr/lib/w3m ${w3m}/libexec/w3m
+
+    # give image previews out of the box when building with w3m
+    substituteInPlace ranger/config/rc.conf \
+      --replace "set preview_images false" "set preview_images true"
+  '';
+
+  meta =  with lib; {
+    description = "File manager with minimalistic curses interface";
+    homepage = "https://ranger.github.io/";
+    license = licenses.gpl3Only;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ toonn magnetophon ];
+  };
+}
diff --git a/pkgs/applications/misc/ranger/default.nix b/pkgs/applications/misc/ranger/default.nix
deleted file mode 100644
index 95f85430ba0b..000000000000
--- a/pkgs/applications/misc/ranger/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{ lib, fetchFromGitHub, python3Packages, file, less, highlight, w3m
-, imagePreviewSupport ? true
-, neoVimSupport ? true
-, improvedEncodingDetection ? true
-, rightToLeftTextSupport ? false
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "ranger";
-  version = "1.9.3";
-
-  src = fetchFromGitHub {
-    owner = "ranger";
-    repo = "ranger";
-    rev = "v${version}";
-    sha256= "1rygfryczanvqxn43lmlkgs04sbqznbvbb9hlbm3h5qgdcl0xlw8";
-  };
-
-  LC_ALL = "en_US.UTF-8";
-
-  checkInputs = with python3Packages; [ pytestCheckHook ];
-  propagatedBuildInputs = [
-    less
-    file
-  ] ++ lib.optionals imagePreviewSupport [ python3Packages.pillow ]
-    ++ lib.optionals neoVimSupport [ python3Packages.pynvim ]
-    ++ lib.optionals improvedEncodingDetection [ python3Packages.chardet ]
-    ++ lib.optionals rightToLeftTextSupport [ python3Packages.python-bidi ];
-
-  preConfigure = ''
-    ${lib.optionalString (highlight != null) ''
-      sed -i -e 's|^\s*highlight\b|${highlight}/bin/highlight|' \
-        ranger/data/scope.sh
-    ''}
-
-    substituteInPlace ranger/__init__.py \
-      --replace "DEFAULT_PAGER = 'less'" "DEFAULT_PAGER = '${lib.getBin less}/bin/less'"
-
-    # give file previews out of the box
-    substituteInPlace ranger/config/rc.conf \
-      --replace /usr/share $out/share \
-      --replace "#set preview_script ~/.config/ranger/scope.sh" "set preview_script $out/share/doc/ranger/config/scope.sh"
-  '' + lib.optionalString imagePreviewSupport ''
-    substituteInPlace ranger/ext/img_display.py \
-      --replace /usr/lib/w3m ${w3m}/libexec/w3m
-
-    # give image previews out of the box when building with w3m
-    substituteInPlace ranger/config/rc.conf \
-      --replace "set preview_images false" "set preview_images true"
-  '';
-
-  meta =  with lib; {
-    description = "File manager with minimalistic curses interface";
-    homepage = "https://ranger.github.io/";
-    license = licenses.gpl3Only;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ toonn magnetophon ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 47e37155301e..150c5a698b55 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9892,7 +9892,7 @@ with pkgs;
 
   rambox-pro = callPackage ../applications/networking/instant-messengers/rambox/pro.nix { };
 
-  ranger = callPackage ../applications/misc/ranger { };
+  ranger = callPackage ../applications/file-managers/ranger { };
 
   rar = callPackage ../tools/archivers/rar { };
 
