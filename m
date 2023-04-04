From: "Aroun Olorin" <zahrun@murena.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systray-x: init at 0.9.2
Date: Tue, 04 Apr 2023 19:13:00 +0000
Message-ID: <224691.patch.2afcfa3df9aa@nixpkgs.nixlore.dev>
In-Reply-To: <224691@nixpkgs.nixlore.dev>
References: <224691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224691/commits/2afcfa3df9aa58ec4ff27d441583b61bd0445358
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mailreaders/systray-x/default.nix         | 47 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/applications/networking/mailreaders/systray-x/default.nix

diff --git a/pkgs/applications/networking/mailreaders/systray-x/default.nix b/pkgs/applications/networking/mailreaders/systray-x/default.nix
new file mode 100644
index 000000000000..7abcbecc96b6
--- /dev/null
+++ b/pkgs/applications/networking/mailreaders/systray-x/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  qtbase,
+  wrapQtAppsHook,
+  knotifications,
+  zip,
+  which,
+  git,
+}:
+stdenv.mkDerivation rec {
+  name = "systray-x";
+
+  src = fetchgit {
+    url = "https://github.com/Ximi1970/systray-x.git";
+    rev = "0.9.2";
+    sha256 = "sha256-rRTyM8dJTfVyPYa43E461yxrUpjvOxGzWz+3IafvOxs=";
+    leaveDotGit = true;
+  };
+
+  buildInputs = [qtbase knotifications];
+  nativeBuildInputs = [zip wrapQtAppsHook which git];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mkdir -p $out/lib/mozilla/native-messaging-hosts
+    mkdir -p $out/lib/mozilla/thunderbird-addons/extensions
+    mv systray-x@Ximi1970.xpi $out/lib/mozilla/thunderbird-addons/extensions
+    mv SysTray-X $out/bin
+    sed -i s@/path/to/native-messaging/app@$out/bin@ app/SysTray_X.json
+    mv app/SysTray_X.json $out/lib/mozilla/native-messaging-hosts
+  '';
+
+  meta = with lib; {
+    description = "A system tray extension for Thunderbird 68+";
+    longDescription = ''
+      The addon uses the WebExtension API's to control an external system dependent system tray application.
+      Needs both the addon AND the companion app installed to work.
+      Will not work with full wayland desktops.
+    '';
+    homepage = "https://github.com/Ximi1970/systray-x";
+    license = licenses.mpl20;
+    maintainers = [maintainers.zahrun];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 963c1d0769fa..55922f5624eb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34093,6 +34093,8 @@ with pkgs;
 
   synergyWithoutGUI = synergy.override { withGUI = false; };
 
+  systray-x = libsForQt5.callPackage ../applications/networking/mailreaders/systray-x { } ;
+
   tabbed = callPackage ../applications/window-managers/tabbed {
     # if you prefer a custom config, write the config.h in tabbed.config.h
     # and enable
