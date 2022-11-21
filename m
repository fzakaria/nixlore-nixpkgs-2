From: "Martino Fontana" <tinozzo123@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] vkBasalt: rename to vkbasalt https://nixos.org/manual/nixpkgs/stable/#sec-package-naming
Date: Mon, 21 Nov 2022 23:06:55 +0000
Message-ID: <202265.patch.c0da4fb02b33@nixpkgs.nixlore.dev>
In-Reply-To: <202265@nixpkgs.nixlore.dev>
References: <202265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202265/commits/c0da4fb02b336473cf19fd262ff489c6f223d457
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/vkBasalt/default.nix | 42 ------------------------
 pkgs/tools/graphics/vkbasalt/default.nix | 42 ++++++++++++++++++++++++
 pkgs/top-level/aliases.nix               |  1 +
 pkgs/top-level/all-packages.nix          |  4 +--
 4 files changed, 45 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/tools/graphics/vkBasalt/default.nix
 create mode 100644 pkgs/tools/graphics/vkbasalt/default.nix

diff --git a/pkgs/tools/graphics/vkBasalt/default.nix b/pkgs/tools/graphics/vkBasalt/default.nix
deleted file mode 100644
index 5ace5af97e50..000000000000
--- a/pkgs/tools/graphics/vkBasalt/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, glslang
-, meson
-, ninja
-, pkg-config
-, libX11
-, spirv-headers
-, vulkan-headers
-, vkBasalt32
-}:
-
-stdenv.mkDerivation rec {
-  pname = "vkBasalt";
-  version = "0.3.2.6";
-
-  src = fetchFromGitHub {
-    owner = "DadSchoorse";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-wk/bmbwdE1sBZPlD+EqXfQWDITIfCelTpoFBtNtZV8Q=";
-  };
-
-  nativeBuildInputs = [ glslang meson ninja pkg-config ];
-  buildInputs = [ libX11 spirv-headers vulkan-headers ];
-  mesonFlags = [ "-Dappend_libdir_vkbasalt=true" ];
-
-  # Include 32bit layer in 64bit build
-  postInstall = lib.optionalString (stdenv.hostPlatform.system == "x86_64-linux") ''
-    ln -s ${vkBasalt32}/share/vulkan/implicit_layer.d/vkBasalt.json \
-      "$out/share/vulkan/implicit_layer.d/vkBasalt32.json"
-  '';
-
-  meta = with lib; {
-    description = "A Vulkan post processing layer for Linux";
-    homepage = "https://github.com/DadSchoorse/vkBasalt";
-    license = licenses.zlib;
-    maintainers = with maintainers; [ kira-bruneau ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/tools/graphics/vkbasalt/default.nix b/pkgs/tools/graphics/vkbasalt/default.nix
new file mode 100644
index 000000000000..0d5139ce20bd
--- /dev/null
+++ b/pkgs/tools/graphics/vkbasalt/default.nix
@@ -0,0 +1,42 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, glslang
+, meson
+, ninja
+, pkg-config
+, libX11
+, spirv-headers
+, vulkan-headers
+, vkbasalt32
+}:
+
+stdenv.mkDerivation rec {
+  pname = "vkbasalt";
+  version = "0.3.2.6";
+
+  src = fetchFromGitHub {
+    owner = "DadSchoorse";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-wk/bmbwdE1sBZPlD+EqXfQWDITIfCelTpoFBtNtZV8Q=";
+  };
+
+  nativeBuildInputs = [ glslang meson ninja pkg-config ];
+  buildInputs = [ libX11 spirv-headers vulkan-headers ];
+  mesonFlags = [ "-Dappend_libdir_vkbasalt=true" ];
+
+  # Include 32bit layer in 64bit build
+  postInstall = lib.optionalString (stdenv.hostPlatform.system == "x86_64-linux") ''
+    ln -s ${vkbasalt32}/share/vulkan/implicit_layer.d/vkBasalt.json \
+      "$out/share/vulkan/implicit_layer.d/vkBasalt32.json"
+  '';
+
+  meta = with lib; {
+    description = "A Vulkan post processing layer for Linux";
+    homepage = "https://github.com/DadSchoorse/vkBasalt";
+    license = licenses.zlib;
+    maintainers = with maintainers; [ kira-bruneau ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 0d4554674b2d..8a503f5dde4c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1563,6 +1563,7 @@ mapAliases ({
   virtmanager = virt-manager; # Added 2019-10-29
   virtmanager-qt = virt-manager-qt; # Added 2019-10-29
   virtviewer = throw "'virtviewer' has been renamed to/replaced by 'virt-viewer'"; # Converted to throw 2022-02-22
+  vkBasalt = vkbasalt; # Added 2022-11-22
   vnc2flv = throw "vnc2flv has been removed: abandoned by upstream"; # Added 2022-03-21
   vorbisTools = throw "'vorbisTools' has been renamed to/replaced by 'vorbis-tools'"; # Converted to throw 2022-02-22
   vtun = throw "vtune has been removed as it's unmaintained upstream"; # Added 2021-10-29
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d772322dab7f..88d6bd9d5897 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12649,8 +12649,8 @@ with pkgs;
 
   vix = callPackage ../tools/misc/vix { };
 
-  vkBasalt = callPackage ../tools/graphics/vkBasalt {
-    vkBasalt32 = pkgsi686Linux.vkBasalt;
+  vkbasalt = callPackage ../tools/graphics/vkbasalt {
+    vkbasalt32 = pkgsi686Linux.vkbasalt;
   };
 
   vkmark = callPackage ../tools/graphics/vkmark { };
