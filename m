From: "Alexander Nortung" <alex_nortung@live.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nordzy-icon-theme: init at unstable-2021-12-14
Date: Sun, 12 Dec 2021 23:18:13 +0000
Message-ID: <150488.patch.3daa5df0d9ec@nixpkgs.nixlore.dev>
In-Reply-To: <150488@nixpkgs.nixlore.dev>
References: <150488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150488/commits/3daa5df0d9ec7eccede4a82c8c60bf76a931241a
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nordzy-icon-theme: init at 5c247a4f19cf9849615631d1bf77727b945b634e

nordzy-icon-theme: etc

Fixed adding multiple themes

nordzy-icon-theme: init at unstable-2021-12-14
---
 pkgs/data/icons/nordzy-icon-theme/default.nix | 52 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/data/icons/nordzy-icon-theme/default.nix

diff --git a/pkgs/data/icons/nordzy-icon-theme/default.nix b/pkgs/data/icons/nordzy-icon-theme/default.nix
new file mode 100644
index 000000000000..97575eedb1d9
--- /dev/null
+++ b/pkgs/data/icons/nordzy-icon-theme/default.nix
@@ -0,0 +1,52 @@
+{ stdenv
+, fetchFromGitHub
+, lib
+, bash
+, gtk3
+, nordzy-themes ? [ "all" ] # Override this to only install selected themes
+}:
+
+let
+  themes-arg-string = lib.strings.concatMapStrings (theme: "-t ${theme} ") nordzy-themes;
+in
+stdenv.mkDerivation rec {
+  pname = "nordzy-icon-theme";
+  version = "unstable-2021-12-14";
+
+  src = fetchFromGitHub {
+    owner = "alvatip";
+    repo = "Nordzy-icon";
+    rev = "5c247a4f19cf9849615631d1bf77727b945b634e";
+    sha256 = "Jqn5CF80xlYJ7H4qI1VEj91vcKPPoMXP5+sPs0ksiC4=";
+  };
+
+  nativeBuildInputs = [ gtk3 ];
+
+  postPatch = ''
+    substituteInPlace install.sh \
+      --replace /bin/bash ${bash}/bin/bash
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/icons
+    ./install.sh --dest $out/share/icons \
+      -n Nordzy \
+      -t ${themes-arg-string}
+
+    runHook postInstall
+  '';
+
+  dontFixup = true;
+
+  meta = with lib; {
+    description = "A free and open source icon theme using the Nord color palette and based on WhiteSur and Numix Icon Theme";
+    homepage = "https://github.com/alvatip/Nordzy-icon";
+    license = licenses.gpl3;
+    platforms = platforms.all;
+    maintainers = with maintainers; [
+      alexnortung
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 65508b727f21..7e2624734571 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23546,6 +23546,8 @@ with pkgs;
 
   nordzy-cursor-theme = callPackage ../data/icons/nordzy-cursor-theme { };
 
+  nordzy-icon-theme = callPackage ../data/icons/nordzy-icon-theme { };
+
   inherit (callPackages ../data/fonts/noto-fonts {})
     noto-fonts noto-fonts-cjk noto-fonts-emoji noto-fonts-emoji-blob-bin noto-fonts-extra;
 
