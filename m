From: "Xander" <xandbi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gruvbox-material-icons-gtk: init at latest-2021-07-25
Date: Fri, 26 Aug 2022 12:17:46 +0000
Message-ID: <188390.patch.f96809a7f5fb@nixpkgs.nixlore.dev>
In-Reply-To: <188390@nixpkgs.nixlore.dev>
References: <188390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188390/commits/f96809a7f5fb058ce6326a1924b427c6a4ade279
X-GitHub-Login: xerbalind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gruvbox-material-icons-gtk/default.nix    | 42 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/data/icons/gruvbox-material-icons-gtk/default.nix

diff --git a/pkgs/data/icons/gruvbox-material-icons-gtk/default.nix b/pkgs/data/icons/gruvbox-material-icons-gtk/default.nix
new file mode 100644
index 000000000000..f73a07878210
--- /dev/null
+++ b/pkgs/data/icons/gruvbox-material-icons-gtk/default.nix
@@ -0,0 +1,42 @@
+{ lib, 
+  stdenv, 
+  fetchFromGitHub , 
+  gtk3, 
+  gtk-engine-murrine, 
+  hicolor-icon-theme, 
+  breeze-icons, 
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gruvbox-material-icons-gtk";
+  version = "latest-2021-07-25";
+
+  src = fetchFromGitHub {
+    owner = "TheGreatMcPain";
+    repo = pname;
+    rev= "cc255d43322ad646bb35924accb0778d5e959626";
+    sha256="sha256-1O34p9iZelqRFBloOSZkxV0Z/7Jffciptpj3fwXPHbc=";
+  };
+
+  nativeBuildInputs = [ gtk3 ];
+
+  propagatedBuildInputs = [ breeze-icons hicolor-icon-theme ];
+
+  propagatedUserEnvPkgs = [
+    gtk-engine-murrine
+  ];
+
+  installPhase = ''
+    cp -r icons/Gruvbox-Material-Dark $out/share/icons
+    gtk-update-icon-cache $out/share/icons/Gruvbox-Material-Dark
+  '';
+
+  meta = with lib; {
+    description = "Gruvbox material icons for GTK based desktop environments";
+    homepage = "https://github.com/TheGreatMcPain/gruvbox-material-gtk";
+    license = licenses.mit;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.xerbalind ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d32cb1c0b0b6..8cca58363a49 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25283,6 +25283,10 @@ with pkgs;
     inherit (plasma5Packages) breeze-icons;
   };
 
+  gruvbox-material-icons-gtk = callPackage ../data/icons/gruvbox-material-icons-gtk {
+    inherit (plasma5Packages) breeze-icons;
+  };
+
   gubbi-font = callPackage ../data/fonts/gubbi { };
 
   gyre-fonts = callPackage ../data/fonts/gyre {};
