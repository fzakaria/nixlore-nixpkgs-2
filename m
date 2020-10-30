From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-shell-extension-pop-shell: init at 1.2.0
Date: Fri, 30 Oct 2020 13:05:27 +0000
Message-ID: <102150.patch.fcf0662807c9@nixpkgs.nixlore.dev>
In-Reply-To: <102150@nixpkgs.nixlore.dev>
References: <102150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102150/commits/fcf0662807c9320ece551223dadb6c49bc15f911
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome-3/extensions/pop-shell/default.nix  | 33 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/desktops/gnome-3/extensions/pop-shell/default.nix

diff --git a/pkgs/desktops/gnome-3/extensions/pop-shell/default.nix b/pkgs/desktops/gnome-3/extensions/pop-shell/default.nix
new file mode 100644
index 000000000000..bb5ba15bfb71
--- /dev/null
+++ b/pkgs/desktops/gnome-3/extensions/pop-shell/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, lib, fetchFromGitHub, glib, nodePackages }:
+
+stdenv.mkDerivation rec {
+  pname = "gnome-shell-extension-pop-shell";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "pop-os";
+    repo = "shell";
+    rev = version;
+    sha256 = "1ba1nrnk4cqgjx5mygqdkw74xlankrkiib9rw0vwkjcgv9bj024a";
+  };
+
+  makeFlags = [ "DESTDIR=$(out)" ];
+  buildInputs = [ glib nodePackages.typescript ];
+
+  postInstall = ''
+    mv $out/usr/* $out
+    rmdir $out/usr
+  '';
+
+  meta = with lib; {
+    description = "A tiling extension for the GNOME Shell";
+    longDescription = ''
+      A keyboard-driven layer for GNOME Shell which allows for quick and
+      sensible navigation and management of windows. The core feature of Pop
+      Shell is the addition of advanced tiling window management.
+    '';
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ ];
+    homepage = src.meta.homepage;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eb4adf5b0858..465ce137327f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27988,6 +27988,7 @@ in
     noannoyance = callPackage ../desktops/gnome-3/extensions/noannoyance { };
     paperwm = callPackage ../desktops/gnome-3/extensions/paperwm { };
     pidgin-im-integration = callPackage ../desktops/gnome-3/extensions/pidgin-im-integration { };
+    pop-shell = callPackage ../desktops/gnome-3/extensions/pop-shell { };
     remove-dropdown-arrows = callPackage ../desktops/gnome-3/extensions/remove-dropdown-arrows { };
     sound-output-device-chooser = callPackage ../desktops/gnome-3/extensions/sound-output-device-chooser { };
     system-monitor = callPackage ../desktops/gnome-3/extensions/system-monitor { };
