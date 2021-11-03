From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] pop-control-center: init at unstable-2021-11-03
Date: Wed, 03 Nov 2021 10:30:59 +0000
Message-ID: <144411.patch.1138af35dc0f@nixpkgs.nixlore.dev>
In-Reply-To: <144411@nixpkgs.nixlore.dev>
References: <144411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144411/commits/1138af35dc0fe8ecbc0427dd3d721363af83dda8
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome/core/pop-control-center/default.nix | 44 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/desktops/gnome/core/pop-control-center/default.nix

diff --git a/pkgs/desktops/gnome/core/pop-control-center/default.nix b/pkgs/desktops/gnome/core/pop-control-center/default.nix
new file mode 100644
index 000000000000..210869e8103c
--- /dev/null
+++ b/pkgs/desktops/gnome/core/pop-control-center/default.nix
@@ -0,0 +1,44 @@
+{ lib, fetchFromGitHub, gnome, pop-desktop-widget, grilo }:
+
+gnome.gnome-control-center.overrideAttrs (old: rec {
+  pname = "pop-control-center";
+
+  src = fetchFromGitHub {
+    owner = "pop-os";
+    repo = "gnome-control-center";
+    # from branch `master_impish`
+    rev = "2dafb76ab69cf4c93e6dd8920c0e10b7cacf0d0f";
+    sha256 = "sha256-SSu3eaSB+4dZNQvsOiQiviHqM+eo4PQkNH97oG3xecc=";
+  };
+
+  buildInputs = old.buildInputs ++ [ grilo pop-desktop-widget ];
+
+  patches = let
+    patchDir = "${src}/debian/patches";
+  in old.patches ++ [
+    # "${patchDir}/pop/pop-allow-sound-above-100.patch"
+    "${patchDir}/pop/pop-mouse-accel.patch"
+    "${patchDir}/pop/pop-shop.patch"
+    # "${patchDir}/pop/pop-upgrade.patch"
+    # "${patchDir}/pop/pop-hidpi.patch"
+    # "${patchDir}/pop/system76-firmware.patch"
+    "${patchDir}/pop/pop-alert-sound.patch"
+    "${patchDir}/pop/remove-diagnostics.patch"
+    # "${patchDir}/pop/gsettings-desktop-schemas-version.patch"
+    "${patchDir}/pop/0001-mouse-Add-Disable-While-Typing-toggle-for-touchpad.patch"
+    "${patchDir}/pop/0001-Do-not-enforce-password-strength-requirements.patch"
+    "${patchDir}/pop/0002-users-Recreate-RunHandler-on-failure.patch"
+    "${patchDir}/pop/cc-search-locations-dialog.patch"
+    "${patchDir}/pop/0001-shell-Fix-bug-when-multiple-panels-use-custom-sideba.patch"
+    "${patchDir}/pop/pop-desktop-widget.patch"
+    "${patchDir}/pop/pop-no-search.patch"
+    "${patchDir}/pop/0001-keyboard-Pop-_OS-changes-with-support-for-multiple-b.patch"
+  ];
+
+  meta = with lib; {
+    description = "Modular IPC-based desktop launcher service for Pop!_OS";
+    maintainers = with maintainers; [ Enzime ];
+    license = licenses.gpl3;
+    homepage = "https://github.com/pop-os/gnome-control-center";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 89549bfbb6f5..a44385824b5d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31238,6 +31238,8 @@ with pkgs;
 
   pop-desktop-widget = callPackage ../desktops/gnome/core/pop-desktop-widget { };
 
+  pop-control-center = callPackage ../desktops/gnome/core/pop-control-center { };
+
   latte-dock = libsForQt5.callPackage ../applications/misc/latte-dock { };
 
   gnome-themes-extra = gnome.gnome-themes-extra;
