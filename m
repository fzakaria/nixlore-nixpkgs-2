From: "remunds" <raban.emunds@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pop-os-shell: init at 1.1.0
Date: Wed, 18 Nov 2020 12:56:47 +0000
Message-ID: <104160.patch.e9d87b089c80@nixpkgs.nixlore.dev>
In-Reply-To: <104160@nixpkgs.nixlore.dev>
References: <104160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104160/commits/e9d87b089c807df08cd05b59f4221004bdb15692
X-GitHub-Login: remunds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/pop-os-shell/default.nix       | 25 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/desktops/gnome-3/extensions/pop-os-shell/default.nix

diff --git a/pkgs/desktops/gnome-3/extensions/pop-os-shell/default.nix b/pkgs/desktops/gnome-3/extensions/pop-os-shell/default.nix
new file mode 100644
index 000000000000..5c98f3b66db0
--- /dev/null
+++ b/pkgs/desktops/gnome-3/extensions/pop-os-shell/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchFromGitHub, nodePackages, glib }:
+
+stdenv.mkDerivation rec {
+  pname = "pop-os-shell";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "pop-os";
+    repo = "shell";
+    rev =  version;
+    sha256 = "sha256-KOp/0R7P/iH52njr7JPDKd4fAoN88d/pfou2gWy5QPk=";
+  };
+
+  nativeBuildInputs = [ glib nodePackages.typescript ];
+
+  makeFlags = [ "INSTALLBASE=$(out)/share/gnome-shell/extensions PLUGIN_BASE=$(out)/share/pop-shell/launcher" ];
+
+  meta = with stdenv.lib; {
+    description = "Keyboard-driven layer for GNOME Shell";
+    license = licenses.gpl3Only;
+    homepage = "https://github.com/pop-os/shell";
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ remunds ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2dbbdf21354a..080c8fa78454 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26469,6 +26469,7 @@ in
     no-title-bar = callPackage ../desktops/gnome-3/extensions/no-title-bar { };
     paperwm = callPackage ../desktops/gnome-3/extensions/paperwm { };
     pidgin-im-integration = callPackage ../desktops/gnome-3/extensions/pidgin-im-integration { };
+    pop-os-shell = callPackage ../desktops/gnome-3/extensions/pop-os-shell { };
     remove-dropdown-arrows = callPackage ../desktops/gnome-3/extensions/remove-dropdown-arrows { };
     sound-output-device-chooser = callPackage ../desktops/gnome-3/extensions/sound-output-device-chooser { };
     system-monitor = callPackage ../desktops/gnome-3/extensions/system-monitor { };
