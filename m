From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] pop-cosmic: init at unstable-2021-11-03
Date: Wed, 03 Nov 2021 10:31:00 +0000
Message-ID: <144411.patch.1d3e0785f793@nixpkgs.nixlore.dev>
In-Reply-To: <144411@nixpkgs.nixlore.dev>
References: <144411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144411/commits/1d3e0785f793b7e6a79269d7966c0a0545578b8f
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome/extensions/manuallyPackaged.nix     |  1 +
 .../gnome/extensions/pop-cosmic/default.nix   | 31 +++++++++++++++++++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/desktops/gnome/extensions/pop-cosmic/default.nix

diff --git a/pkgs/desktops/gnome/extensions/manuallyPackaged.nix b/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
index 5dd4120a8551..7b7f4e288724 100644
--- a/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
+++ b/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
@@ -16,6 +16,7 @@
   "no-title-bar@jonaspoehler.de" = callPackage ./no-title-bar { };
   "paperwm@hedning:matrix.org" = callPackage ./paperwm { };
   "pidgin@muffinmad" = callPackage ./pidgin-im-integration { };
+  "pop-cosmic@system76.com" = callPackage ./pop-cosmic { };
   "pop-shell@system76.com" = callPackage ./pop-shell { };
   "sound-output-device-chooser@kgshank.net" = callPackage ./sound-output-device-chooser { };
   "system-monitor@paradoxxx.zero.gmail.com" = callPackage ./system-monitor { };
diff --git a/pkgs/desktops/gnome/extensions/pop-cosmic/default.nix b/pkgs/desktops/gnome/extensions/pop-cosmic/default.nix
new file mode 100644
index 000000000000..8d1f4ef9f9e1
--- /dev/null
+++ b/pkgs/desktops/gnome/extensions/pop-cosmic/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, lib, fetchFromGitHub, glib }:
+
+stdenv.mkDerivation rec {
+  pname = "gnome-shell-extension-pop-cosmic";
+  version = "unstable-2021-11-03";
+
+  src = fetchFromGitHub {
+    owner = "pop-os";
+    repo = "cosmic";
+    # from branch `master_impish`
+    rev = "fbcaa2c071330a73e7b13b407e8b7fb0251eeace";
+    sha256 = "sha256-hgEbGG3ZQwSCeMvu8NiPA6SdO+Y2THD/nEoTzRRxdFs=";
+  };
+
+  nativeBuildInputs = [ glib ];
+
+  makeFlags = [ "XDG_DATA_HOME=$(out)/share" ];
+
+  passthru = {
+    extensionUuid = "pop-cosmic@system76.com";
+    extensionPortalSlug = "pop-cosmic";
+  };
+
+  meta = with lib; {
+    description = "Computer Operating System Main Interface Components";
+    license = licenses.gpl3Only;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ Enzime ];
+    homepage = "https://github.com/pop-os/cosmic";
+  };
+}
