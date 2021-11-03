From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] cosmic-workspaces: init at unstable-2021-11-03
Date: Wed, 03 Nov 2021 10:30:57 +0000
Message-ID: <144411.patch.64d24bd0791e@nixpkgs.nixlore.dev>
In-Reply-To: <144411@nixpkgs.nixlore.dev>
References: <144411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144411/commits/64d24bd0791e29416d85a523bed0c1340ef2411a
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/cosmic-workspaces/default.nix  | 31 +++++++++++++++++++
 .../gnome/extensions/manuallyPackaged.nix     |  1 +
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/desktops/gnome/extensions/cosmic-workspaces/default.nix

diff --git a/pkgs/desktops/gnome/extensions/cosmic-workspaces/default.nix b/pkgs/desktops/gnome/extensions/cosmic-workspaces/default.nix
new file mode 100644
index 000000000000..cfca88bc64ab
--- /dev/null
+++ b/pkgs/desktops/gnome/extensions/cosmic-workspaces/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, lib, fetchFromGitHub, glib }:
+
+stdenv.mkDerivation rec {
+  pname = "gnome-shell-extension-cosmic-workspaces";
+  version = "unstable-2021-11-03";
+
+  src = fetchFromGitHub {
+    owner = "pop-os";
+    repo = "cosmic-workspaces";
+    # from branch `master_impish`
+    rev = "678b34bdcdec14471665b87092ca16f6857dac66";
+    sha256 = "sha256-RhdNG9FQRat4mBNfB5G1VflzzyixXfdOUg4BfmPceCQ=";
+  };
+
+  nativeBuildInputs = [ glib ];
+
+  makeFlags = [ "XDG_DATA_HOME=$(out)/share" ];
+
+  passthru = {
+    extensionUuid = "cosmic-workspaces@system76.com";
+    extensionPortalSlug = "cosmic-workspaces";
+  };
+
+  meta = with lib; {
+    description = "Vertically stacked workspaces (Pop!_OS fork)";
+    license = licenses.gpl3Only;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ Enzime ];
+    homepage = "https://github.com/pop-os/cosmic-workspaces";
+  };
+}
diff --git a/pkgs/desktops/gnome/extensions/manuallyPackaged.nix b/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
index 5d9785fb8011..5dd4120a8551 100644
--- a/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
+++ b/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
@@ -3,6 +3,7 @@
   "arcmenu@arcmenu.com" = callPackage ./arcmenu { };
   "clock-override@gnomeshell.kryogenix.org" = callPackage ./clock-override { };
   "cosmic-dock@system76.com" = callPackage ./cosmic-dock { };
+  "cosmic-workspaces@system76.com" = callPackage ./cosmic-workspaces { };
   "dash-to-panel@jderose9.github.com" = callPackage ./dash-to-panel { };
   "drop-down-terminal@gs-extensions.zzrough.org" = callPackage ./drop-down-terminal { };
   "EasyScreenCast@iacopodeenosee.gmail.com" = callPackage ./EasyScreenCast { };
