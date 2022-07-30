From: "Zoey de Souza Pessanha" <zoey.spessanha@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fix omni-gtk-theme folder name
Date: Sat, 30 Jul 2022 18:29:43 +0000
Message-ID: <184020.patch.bdceffb417bf@nixpkgs.nixlore.dev>
In-Reply-To: <184020@nixpkgs.nixlore.dev>
References: <184020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184020/commits/bdceffb417bfcd5734342e153ffd07b947515ff8
X-GitHub-Login: zoedsoupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/omni-gtk-theme/default.nix | 36 +++++++++++++++++++++
 pkgs/data/themes/omni-theme-gtk/default.nix | 36 ---------------------
 2 files changed, 36 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/data/themes/omni-gtk-theme/default.nix
 delete mode 100644 pkgs/data/themes/omni-theme-gtk/default.nix

diff --git a/pkgs/data/themes/omni-gtk-theme/default.nix b/pkgs/data/themes/omni-gtk-theme/default.nix
new file mode 100644
index 000000000000..e7a8397eb9c0
--- /dev/null
+++ b/pkgs/data/themes/omni-gtk-theme/default.nix
@@ -0,0 +1,36 @@
+{ lib, stdenv, fetchFromGitHub, gtk-engine-murrine }:
+
+let
+  themeName = "Omni";
+in
+stdenv.mkDerivation {
+  pname = "omni-gtk-theme";
+  version = "unstable-2021-03-30";
+
+  src = fetchFromGitHub {
+    owner = "getomni";
+    repo = "gtk";
+    rev = "e81b3fbebebf53369cffe1fb662abc400edb04f7";
+    sha256 = "sha256-NSZjkG+rY6h8d7FYq5kipPAjMDAgyaYAgOOOJlfqBCI=";
+  };
+
+  propagatedUserEnvPkgs = [
+    gtk-engine-murrine
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/themes/${themeName}
+    cp -a {assets,gnome-shell,gtk-2.0,gtk-3.0,gtk-3.20,index.theme,metacity-1,unity,xfwm4} $out/share/themes/${themeName}
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Dark theme created by Rocketseat";
+    homepage = "https://github.com/getomni/gtk";
+    license = licenses.gpl3;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ zoedsoupe ];
+  };
+}
diff --git a/pkgs/data/themes/omni-theme-gtk/default.nix b/pkgs/data/themes/omni-theme-gtk/default.nix
deleted file mode 100644
index e7a8397eb9c0..000000000000
--- a/pkgs/data/themes/omni-theme-gtk/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, gtk-engine-murrine }:
-
-let
-  themeName = "Omni";
-in
-stdenv.mkDerivation {
-  pname = "omni-gtk-theme";
-  version = "unstable-2021-03-30";
-
-  src = fetchFromGitHub {
-    owner = "getomni";
-    repo = "gtk";
-    rev = "e81b3fbebebf53369cffe1fb662abc400edb04f7";
-    sha256 = "sha256-NSZjkG+rY6h8d7FYq5kipPAjMDAgyaYAgOOOJlfqBCI=";
-  };
-
-  propagatedUserEnvPkgs = [
-    gtk-engine-murrine
-  ];
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/share/themes/${themeName}
-    cp -a {assets,gnome-shell,gtk-2.0,gtk-3.0,gtk-3.20,index.theme,metacity-1,unity,xfwm4} $out/share/themes/${themeName}
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Dark theme created by Rocketseat";
-    homepage = "https://github.com/getomni/gtk";
-    license = licenses.gpl3;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ zoedsoupe ];
-  };
-}
