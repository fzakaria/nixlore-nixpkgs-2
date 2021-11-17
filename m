From: "Hollow Man" <hollowman@hollowman.ml>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.customize-ibus: init at 78
Date: Wed, 17 Nov 2021 07:51:32 +0000
Message-ID: <146353.patch.07f28c5918a7@nixpkgs.nixlore.dev>
In-Reply-To: <146353@nixpkgs.nixlore.dev>
References: <146353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146353/commits/07f28c5918a7abf20ade140db985db5a362e9274
X-GitHub-Login: HollowMan6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Hollow Man <hollowman@hollowman.ml>
---
 maintainers/maintainer-list.nix               |  6 +++
 .../extensions/customize-ibus/default.nix     | 41 +++++++++++++++++++
 .../gnome/extensions/manuallyPackaged.nix     |  1 +
 3 files changed, 48 insertions(+)
 create mode 100644 pkgs/desktops/gnome/extensions/customize-ibus/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3b5ad02719e6..f81058fbd082 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4717,6 +4717,12 @@
     githubId = 896431;
     name = "Chris Hodapp";
   };
+  hollowman6 = {
+    email = "hollowman@hollowman.ml";
+    github = "HollowMan6";
+    githubId = 43995067;
+    name = "Songlin Jiang";
+  };
   holymonson = {
     email = "holymonson@gmail.com";
     github = "holymonson";
diff --git a/pkgs/desktops/gnome/extensions/customize-ibus/default.nix b/pkgs/desktops/gnome/extensions/customize-ibus/default.nix
new file mode 100644
index 000000000000..4630c0f70ed1
--- /dev/null
+++ b/pkgs/desktops/gnome/extensions/customize-ibus/default.nix
@@ -0,0 +1,41 @@
+{ lib, stdenv, fetchFromGitHub, gnome, gettext, glib, ibus }:
+
+stdenv.mkDerivation rec {
+  pname = "gnome-shell-extension-customize-ibus";
+  version = "78";
+
+  src = fetchFromGitHub {
+    owner = "openSUSE";
+    repo = "Customize-IBus";
+    rev = "v${version}";
+    sha256 = "1hnnsjriq7xaakk8biwz55mn077lnm9nsmi4wz5zk7clgxmasvq9";
+  };
+
+  passthru = {
+    extensionUuid = "customize-ibus@hollowman.ml";
+    extensionPortalSlug = "customize-ibus";
+  };
+
+  nativeBuildInputs = [ gettext glib ];
+
+  buildPhase = ''
+    runHook preBuild
+    make _build VERSION=${version}
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out/share/gnome-shell/extensions/"
+    cp -r _build "$out/share/gnome-shell/extensions/customize-ibus@hollowman.ml"
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Full customization of appearance, behavior, system tray and input source indicator for IBus";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ hollowman6 ];
+    homepage = "https://github.com/openSUSE/Customize-IBus";
+    broken = versionOlder gnome.gnome-shell.version "3.34";
+  };
+}
diff --git a/pkgs/desktops/gnome/extensions/manuallyPackaged.nix b/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
index 1c648e4a047c..7e6cc58d286a 100644
--- a/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
+++ b/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
@@ -3,6 +3,7 @@
   "arcmenu@arcmenu.com" = callPackage ./arcmenu { };
   "caffeine@patapon.info" = callPackage ./caffeine { };
   "clock-override@gnomeshell.kryogenix.org" = callPackage ./clock-override { };
+  "customize-ibus@hollowman.ml" = callPackage ./customize-ibus { };
   "dash-to-panel@jderose9.github.com" = callPackage ./dash-to-panel { };
   "drop-down-terminal@gs-extensions.zzrough.org" = callPackage ./drop-down-terminal { };
   "EasyScreenCast@iacopodeenosee.gmail.com" = callPackage ./EasyScreenCast { };
