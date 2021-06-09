From: "Mihai Fufezan" <fufexan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orchis: rename to orchis-theme
Date: Wed, 09 Jun 2021 14:48:55 +0000
Message-ID: <126377.patch.972898113cdb@nixpkgs.nixlore.dev>
In-Reply-To: <126377@nixpkgs.nixlore.dev>
References: <126377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126377/commits/972898113cdb7bafc8173bde5c0b515b1d83b429
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

orchis-theme: 2021-04-20 -> 2021-06-09
---
 pkgs/data/themes/orchis-theme/default.nix | 45 +++++++++++++++++++++
 pkgs/data/themes/orchis/default.nix       | 49 -----------------------
 pkgs/top-level/aliases.nix                |  1 +
 pkgs/top-level/all-packages.nix           |  2 +-
 4 files changed, 47 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/data/themes/orchis-theme/default.nix
 delete mode 100644 pkgs/data/themes/orchis/default.nix

diff --git a/pkgs/data/themes/orchis-theme/default.nix b/pkgs/data/themes/orchis-theme/default.nix
new file mode 100644
index 000000000000..b63e9c06d29c
--- /dev/null
+++ b/pkgs/data/themes/orchis-theme/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, stdenvNoCC
+, fetchFromGitHub
+, gtk3
+, gnome-themes-extra
+, gtk-engine-murrine
+, sassc
+, accentColor ? "default"
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "orchis-theme";
+  version = "2021-06-09";
+
+  src = fetchFromGitHub {
+    repo = "Orchis-theme";
+    owner = "vinceliuice";
+    rev = version;
+    sha256 = "sha256-YlrocFDk3da2eqxbJ5lPUUxHHvJZx19LOa0MSljWY8Q=";
+  };
+
+  nativeBuildInputs = [ gtk3 sassc ];
+
+  buildInputs = [ gnome-themes-extra ];
+
+  propagatedUserEnvPkgs = [ gtk-engine-murrine ];
+
+  preInstall = ''
+    mkdir -p $out/share/themes
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    bash install.sh -d $out/share/themes -t ${accentColor}
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A Material Design theme for GNOME/GTK based desktop environments.";
+    homepage = "https://github.com/vinceliuice/Orchis-theme";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.fufexan ];
+  };
+}
diff --git a/pkgs/data/themes/orchis/default.nix b/pkgs/data/themes/orchis/default.nix
deleted file mode 100644
index a53e2f79f6a6..000000000000
--- a/pkgs/data/themes/orchis/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{ lib
-, stdenvNoCC
-, fetchFromGitHub
-, gtk3
-, gnome-themes-extra
-, gtk-engine-murrine
-, sassc
-, accentColor ? "default"
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "orchis";
-  version = "2021-04-20";
-
-  src = fetchFromGitHub {
-    repo = "Orchis-theme";
-    owner = "vinceliuice";
-    rev = version;
-    sha256 = "sha256-cCUmainVTqFztZGpL2z2Zj6zcE2SQBWrec6yNFUMo5M=";
-  };
-
-  nativeBuildInputs = [ gtk3 sassc ];
-
-  buildInputs = [ gnome-themes-extra ];
-
-  propagatedUserEnvPkgs = [ gtk-engine-murrine ];
-
-  dontPatch = true;
-  dontConfigure = true;
-  dontBuild = true;
-
-  preInstall = ''
-    mkdir -p $out/share/themes
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    bash install.sh -d $out/share/themes -t ${accentColor}
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "A Material Design theme for GNOME/GTK based desktop environments.";
-    homepage = "https://github.com/vinceliuice/Orchis-theme";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.fufexan ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 08d8ed9494f3..cac2927d5d54 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -515,6 +515,7 @@ mapAliases ({
   openjpeg_2 = openjpeg; # added 2021-01-25
   opensans-ttf = open-sans; # added 2018-12-04
   openssh_with_kerberos = openssh; # added 2018-01-28
+  orchis = orchis-theme; # added 2021-06-09
   onnxruntime = throw "onnxruntime has been removed due to poor maintainability"; # added 2020-12-04
   osquery = throw "osquery has been removed."; # added 2019-11-24
   osxfuse = macfuse-stubs; # added 2021-03-20
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 89e316fbcd04..061f50deca2f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22184,7 +22184,7 @@ in
 
   orbitron = callPackage ../data/fonts/orbitron { };
 
-  orchis = callPackage ../data/themes/orchis { };
+  orchis-theme = callPackage ../data/themes/orchis-theme { };
 
   orion = callPackage ../data/themes/orion {};
 
