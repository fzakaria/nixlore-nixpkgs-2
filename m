From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] cosmic-dock: init at unstable-2021-11-03
Date: Wed, 03 Nov 2021 10:30:56 +0000
Message-ID: <144411.patch.63d12765913a@nixpkgs.nixlore.dev>
In-Reply-To: <144411@nixpkgs.nixlore.dev>
References: <144411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144411/commits/63d12765913a5b8698cbaf4939b5b28b1b77eec0
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome/extensions/cosmic-dock/default.nix  | 31 +++++++++++++++++++
 .../gnome/extensions/manuallyPackaged.nix     |  1 +
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/desktops/gnome/extensions/cosmic-dock/default.nix

diff --git a/pkgs/desktops/gnome/extensions/cosmic-dock/default.nix b/pkgs/desktops/gnome/extensions/cosmic-dock/default.nix
new file mode 100644
index 000000000000..97b8f76d3ccb
--- /dev/null
+++ b/pkgs/desktops/gnome/extensions/cosmic-dock/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, lib, fetchFromGitHub, glib, sassc }:
+
+stdenv.mkDerivation rec {
+  pname = "gnome-shell-extension-cosmic-dock";
+  version = "unstable-2021-11-03";
+
+  src = fetchFromGitHub {
+    owner = "pop-os";
+    repo = "cosmic-dock";
+    # from branch `master_impish`
+    rev = "acb33c1c25866655e11191a781055ac272acfdc3";
+    sha256 = "sha256-MM5E8T6xWamfi7ABgTgG8WmuX0bvdmZHu8bmys1og2k=";
+  };
+
+  nativeBuildInputs = [ glib sassc ];
+
+  makeFlags = [ "XDG_DATA_HOME=$(out)/share" ];
+
+  passthru = {
+    extensionUuid = "cosmic-dock@system76.com";
+    extensionPortalSlug = "cosmic-dock";
+  };
+
+  meta = with lib; {
+    description = "Cosmic Dock (Pop!_OS fork of Ubuntu Dock)";
+    license = licenses.gpl3Only;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ Enzime ];
+    homepage = "https://github.com/pop-os/cosmic-dock";
+  };
+}
diff --git a/pkgs/desktops/gnome/extensions/manuallyPackaged.nix b/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
index a08af5734e47..5d9785fb8011 100644
--- a/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
+++ b/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
@@ -2,6 +2,7 @@
 {
   "arcmenu@arcmenu.com" = callPackage ./arcmenu { };
   "clock-override@gnomeshell.kryogenix.org" = callPackage ./clock-override { };
+  "cosmic-dock@system76.com" = callPackage ./cosmic-dock { };
   "dash-to-panel@jderose9.github.com" = callPackage ./dash-to-panel { };
   "drop-down-terminal@gs-extensions.zzrough.org" = callPackage ./drop-down-terminal { };
   "EasyScreenCast@iacopodeenosee.gmail.com" = callPackage ./EasyScreenCast { };
