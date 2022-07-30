From: "Zoey de Souza Pessanha" <zoey.spessanha@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] omini-gtk-theme: init at unstable-2021-03-30
Date: Sat, 30 Jul 2022 18:29:42 +0000
Message-ID: <184020.patch.ca2b117c5d4a@nixpkgs.nixlore.dev>
In-Reply-To: <184020@nixpkgs.nixlore.dev>
References: <184020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184020/commits/ca2b117c5d4ab1b040ac7502249c787b42898b1e
X-GitHub-Login: zoedsoupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rename omni package name

Update pkgs/data/themes/omni-theme-gtk/default.nix

Co-authored-by: José Romildo Malaquias <malaquias@gmail.com>

Update pkgs/data/themes/omni-theme-gtk/default.nix

Co-authored-by: José Romildo Malaquias <malaquias@gmail.com>
---
 pkgs/data/themes/omni-theme-gtk/default.nix | 36 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/data/themes/omni-theme-gtk/default.nix

diff --git a/pkgs/data/themes/omni-theme-gtk/default.nix b/pkgs/data/themes/omni-theme-gtk/default.nix
new file mode 100644
index 000000000000..e7a8397eb9c0
--- /dev/null
+++ b/pkgs/data/themes/omni-theme-gtk/default.nix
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e675d943b06b..abbf18bcfabd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25243,6 +25243,8 @@ with pkgs;
 
   oldsindhi = callPackage ../data/fonts/oldsindhi { };
 
+  omni-gtk-theme = callPackage ../data/themes/omni-gtk-theme { };
+
   onestepback = callPackage ../data/themes/onestepback { };
 
   open-dyslexic = callPackage ../data/fonts/open-dyslexic { };
