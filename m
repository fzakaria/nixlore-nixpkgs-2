From: "rewine" <lhongxu@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] srain: init at 1.3.0
Date: Sun, 07 Nov 2021 16:39:18 +0000
Message-ID: <144992.patch.74c2e14eba8c@nixpkgs.nixlore.dev>
In-Reply-To: <144992@nixpkgs.nixlore.dev>
References: <144992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144992/commits/74c2e14eba8c5be35a234271959abd9107258f75
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../networking/irc/srain/default.nix          | 41 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 49 insertions(+)
 create mode 100644 pkgs/applications/networking/irc/srain/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6459c81087cb..97b81d503c8c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9560,6 +9560,12 @@
     githubId = 165283;
     name = "Alexey Kutepov";
   };
+  rewine = {
+    email = "lhongxu@outlook.com";
+    github = "wineee";
+    githubId = 22803888;
+    name = "Lu Hongxu";
+  };
   rgrunbla = {
     email = "remy@grunblatt.org";
     github = "rgrunbla";
diff --git a/pkgs/applications/networking/irc/srain/default.nix b/pkgs/applications/networking/irc/srain/default.nix
new file mode 100644
index 000000000000..92c74e76ffc2
--- /dev/null
+++ b/pkgs/applications/networking/irc/srain/default.nix
@@ -0,0 +1,41 @@
+{ lib, stdenv, fetchFromGitHub, pkg-config, gtk3
+, libconfig, libsoup, libsecret, openssl, gettext
+, glib, glib-networking, appstream-glib, dbus-glib, gnome
+, python3, python3Packages # sphinx-build
+, meson, ninja, makeWrapper, wrapGAppsHook
+}:
+
+stdenv.mkDerivation rec {
+  pname = "srain";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "SrainApp";
+    repo = "srain";
+    rev = version;
+    sha256 = "14s0h5wgvlkdylnjis2fa7m835142jzw0d0yqjnir1wqnwmq1rld";
+  };
+
+  nativeBuildInputs = [ 
+    meson ninja pkg-config 
+    gettext appstream-glib 
+    makeWrapper wrapGAppsHook
+    python3Packages.sphinx   
+  ];
+
+  buildInputs = [
+    gtk3 glib glib-networking dbus-glib
+    libconfig libsoup libsecret openssl
+    gnome.adwaita-icon-theme
+  ];
+
+  mesonBuildType = "release";
+
+  meta = with lib; {
+    description = "Modern IRC client written in GTK.";
+    homepage = "https://srain.im";
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ "rewine" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ca55821a01eb..49a261c97cbe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25636,6 +25636,8 @@ with pkgs;
     withPortAudio = stdenv.isDarwin;
   };
 
+  srain = callPackage ../applications/networking/irc/srain { };
+
   super-productivity = callPackage ../applications/office/super-productivity { };
 
   wlroots = callPackage ../development/libraries/wlroots {
