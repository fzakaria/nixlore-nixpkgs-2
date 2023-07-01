From: "Cobalt" <cobalt@cobalt.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] feat: Add catppuccin sddm theme
Date: Sat, 01 Jul 2023 23:45:12 +0000
Message-ID: <240990.patch.095a6fa9dae8@nixpkgs.nixlore.dev>
In-Reply-To: <240990@nixpkgs.nixlore.dev>
References: <240990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240990/commits/095a6fa9dae86e16b8b88a60a3d1462853a4adc3
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../display-managers/sddm/sddm-catppuccin.nix | 27 +++++++++++++++++++
 pkgs/top-level/qt5-packages.nix               |  1 +
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/applications/display-managers/sddm/sddm-catppuccin.nix

diff --git a/pkgs/applications/display-managers/sddm/sddm-catppuccin.nix b/pkgs/applications/display-managers/sddm/sddm-catppuccin.nix
new file mode 100644
index 000000000000..c15185182ba3
--- /dev/null
+++ b/pkgs/applications/display-managers/sddm/sddm-catppuccin.nix
@@ -0,0 +1,27 @@
+{ stdenv, lib, fetchFromGitHub, flavor ? "mocha" }:
+stdenv.mkDerivation {
+  pname = "sddm-catppuccin-theme";
+  version = "0.0.0b0";
+
+  dontBuild = true;
+  installPhase = ''
+    mkdir -p $out/share/sddm/themes
+    mv src/catppuccin-${flavor} $out/share/sddm/themes/catppuccin-${flavor}
+  '';
+
+  src = fetchFromGitHub {
+    owner = "catppuccin";
+    repo = "sddm";
+    # Main @ bde6932
+    rev = "bde6932e1ae0f8fdda76eff5c81ea8d3b7d653c0";
+    sha256 = "ceaK/I5lhFz6c+UafQyQVJIzzPxjmsscBgj8130D4dE=";
+  };
+
+  meta = {
+    description = "Soothing pastel theme for SDDM";
+    homepage = "https://github.com/catppuccin/sddm";
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+    license = [ lib.licenses.mit ];
+  };
+}
diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index 58c2e2001839..d7ad50f8479a 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -235,6 +235,7 @@ in (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdParty // kdeGea
   # Not a library, but we do want it to be built for every qt version there
   # is, to allow users to choose the right build if needed.
   sddm = callPackage ../applications/display-managers/sddm { };
+  sddm-catppuccin = callPackage ../applications/display-managers/sddm/sddm-catppuccin.nix {};
 
   signond = callPackage ../development/libraries/signond {};
 
