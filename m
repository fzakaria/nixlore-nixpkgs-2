From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] kanshi: rename from tools/misc to tools/wayland
Date: Tue, 16 Feb 2021 15:38:49 +0000
Message-ID: <113319.patch.fa1d3eee7471@nixpkgs.nixlore.dev>
In-Reply-To: <113319@nixpkgs.nixlore.dev>
References: <113319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113319/commits/fa1d3eee74718a1b1dbbac699d040ca049971f18
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/kanshi/default.nix    | 33 ----------------------
 pkgs/tools/wayland/kanshi/default.nix | 40 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  4 +--
 3 files changed, 42 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/tools/misc/kanshi/default.nix
 create mode 100644 pkgs/tools/wayland/kanshi/default.nix

diff --git a/pkgs/tools/misc/kanshi/default.nix b/pkgs/tools/misc/kanshi/default.nix
deleted file mode 100644
index 90ee2a3446b5..000000000000
--- a/pkgs/tools/misc/kanshi/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, meson, ninja, pkg-config, scdoc, wayland }:
-
-stdenv.mkDerivation rec {
-  pname = "kanshi";
-  version = "1.1.0";
-
-  src = fetchFromGitHub {
-    owner = "emersion";
-    repo = "kanshi";
-    rev = "v${version}";
-    sha256 = "0nbpgm8qnn7ljsg9vgs35kl8l4rrk542vdcbx8wrn9r909ld3x92";
-  };
-
-  nativeBuildInputs = [ meson ninja pkg-config scdoc ];
-  buildInputs = [ wayland ];
-
-  meta = with lib; {
-    description = "Dynamic display configuration tool";
-    longDescription = ''
-      kanshi allows you to define output profiles that are automatically enabled
-      and disabled on hotplug. For instance, this can be used to turn a laptop's
-      internal screen off when docked.
-
-      kanshi can be used on Wayland compositors supporting the
-      wlr-output-management protocol.
-    '';
-    homepage = "https://github.com/emersion/kanshi";
-    downloadPage = "https://github.com/emersion/kanshi";
-    license = licenses.mit;
-    maintainers = with maintainers; [ balsoft ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/tools/wayland/kanshi/default.nix b/pkgs/tools/wayland/kanshi/default.nix
new file mode 100644
index 000000000000..c661c98a24bb
--- /dev/null
+++ b/pkgs/tools/wayland/kanshi/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, meson
+, ninja
+, pkg-config
+, scdoc
+, wayland
+}:
+
+stdenv.mkDerivation rec {
+  pname = "kanshi";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "emersion";
+    repo = "kanshi";
+    rev = "v${version}";
+    sha256 = "0nbpgm8qnn7ljsg9vgs35kl8l4rrk542vdcbx8wrn9r909ld3x92";
+  };
+
+  nativeBuildInputs = [ meson ninja pkg-config scdoc ];
+  buildInputs = [ wayland ];
+
+  meta = with lib; {
+    homepage = "https://github.com/emersion/kanshi";
+    description = "Dynamic display configuration tool";
+    longDescription = ''
+      kanshi allows you to define output profiles that are automatically enabled
+      and disabled on hotplug. For instance, this can be used to turn a laptop's
+      internal screen off when docked.
+
+      kanshi can be used on Wayland compositors supporting the
+      wlr-output-management protocol.
+    '';
+    license = licenses.mit;
+    maintainers = with maintainers; [ balsoft ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e9bf3f79b6cd..59051acbf709 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1966,6 +1966,8 @@ in
 
   clipman = callPackage ../tools/wayland/clipman { };
 
+  kanshi = callPackage ../tools/wayland/kanshi { };
+
   clipster = callPackage ../tools/misc/clipster { };
 
   contrast = callPackage ../applications/accessibility/contrast { };
@@ -23122,8 +23124,6 @@ in
 
   kanboard = callPackage ../applications/misc/kanboard { };
 
-  kanshi = callPackage ../tools/misc/kanshi { };
-
   kapitonov-plugins-pack = callPackage ../applications/audio/kapitonov-plugins-pack { };
 
   kapow = libsForQt5.callPackage ../applications/misc/kapow { };
