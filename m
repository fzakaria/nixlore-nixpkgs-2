From: "Xander" <xandbi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gruvbox-material-icons-gtk: init at unstable-2021-07-25
Date: Fri, 26 Aug 2022 14:46:35 +0000
Message-ID: <188402.patch.acbdc508a876@nixpkgs.nixlore.dev>
In-Reply-To: <188402@nixpkgs.nixlore.dev>
References: <188402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188402/commits/acbdc508a8764822fcd48dc328e27945fd8795c6
X-GitHub-Login: xerbalind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gruvbox-material-icons-gtk/default.nix    | 44 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/data/icons/gruvbox-material-icons-gtk/default.nix

diff --git a/pkgs/data/icons/gruvbox-material-icons-gtk/default.nix b/pkgs/data/icons/gruvbox-material-icons-gtk/default.nix
new file mode 100644
index 000000000000..0533ad5516a1
--- /dev/null
+++ b/pkgs/data/icons/gruvbox-material-icons-gtk/default.nix
@@ -0,0 +1,44 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, gtk3
+, gtk-engine-murrine
+, hicolor-icon-theme
+, breeze-icons
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gruvbox-material-gtk";
+  version = "unstable-2021-07-25";
+
+  src = fetchFromGitHub {
+    owner = "TheGreatMcPain";
+    repo = pname;
+    rev = "cc255d43322ad646bb35924accb0778d5e959626";
+    sha256 = "sha256-1O34p9iZelqRFBloOSZkxV0Z/7Jffciptpj3fwXPHbc=";
+  };
+
+  nativeBuildInputs = [ gtk3 ];
+
+  propagatedBuildInputs = [ breeze-icons hicolor-icon-theme ];
+
+  propagatedUserEnvPkgs = [ gtk-engine-murrine ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/icons
+    cp -r icons/Gruvbox-Material-Dark $out/share/icons
+    gtk-update-icon-cache $out/share/icons/Gruvbox-Material-Dark
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Gruvbox material icons for GTK based desktop environments";
+    homepage = "https://github.com/TheGreatMcPain/gruvbox-material-gtk";
+    license = licenses.mit;
+    maintainers = [ maintainers.xerbalind ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7745fc6afec1..b0f23cacaad8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25281,6 +25281,10 @@ with pkgs;
     inherit (plasma5Packages) breeze-icons;
   };
 
+  gruvbox-material-icons-gtk = callPackage ../data/icons/gruvbox-material-icons-gtk {
+    inherit (plasma5Packages) breeze-icons;
+  };
+
   gubbi-font = callPackage ../data/fonts/gubbi { };
 
   gyre-fonts = callPackage ../data/fonts/gyre {};
