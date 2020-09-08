From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cinnamon.blueberry: init at 1.3.9
Date: Tue, 08 Sep 2020 12:52:46 +0000
Message-ID: <97446.patch.2667cef55179@nixpkgs.nixlore.dev>
In-Reply-To: <97446@nixpkgs.nixlore.dev>
References: <97446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97446/commits/2667cef5517907bfc1629eb2267f36720225e46c
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/cinnamon/blueberry/default.nix | 57 ++++++++++++++++++++
 pkgs/desktops/cinnamon/default.nix           |  1 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/desktops/cinnamon/blueberry/default.nix

diff --git a/pkgs/desktops/cinnamon/blueberry/default.nix b/pkgs/desktops/cinnamon/blueberry/default.nix
new file mode 100644
index 000000000000..c0285564fb1f
--- /dev/null
+++ b/pkgs/desktops/cinnamon/blueberry/default.nix
@@ -0,0 +1,57 @@
+{ stdenv
+, wrapGAppsHook
+, gettext
+, file
+, python3
+, pavucontrol
+, fetchFromGitHub
+, utillinux
+, gobject-introspection
+, gnome3
+, glib
+, gtk3
+, xapps
+}:
+
+stdenv.mkDerivation rec {
+  pname = "blueberry";
+  version = "1.3.9";
+
+  src = fetchFromGitHub {
+    owner = "linuxmint";
+    repo = pname;
+    rev = version;
+    sha256 = "0llvz1h2dmvhvwkkvl0q4ggi1nmdbllw34ppnravs5lybqkicyw9";
+  };
+
+  buildInputs = [
+    utillinux # rfkill
+    glib
+    gtk3
+    pavucontrol
+    (python3.withPackages(ps: with ps; [ pygobject3 setproctitle pydbus ]))
+    gnome3.gnome-bluetooth
+    xapps
+  ];
+
+  nativeBuildInputs = [
+    wrapGAppsHook
+    gettext
+    gobject-introspection
+  ];
+
+  postPatch = ''
+    find . -type f -exec sed -i \
+      -e s,/usr/lib/blueberry,$out/lib/blueberry,g \
+      -e s,/usr/bin/pavucontrol,${pavucontrol}/bin/pavucontrol,g \
+      -e s,/usr/share/locale,$out/share/locale,g \
+      -e s,/usr/sbin/rfkill,${utillinux}/bin/rfkill,g \
+      -e s,/usr/bin/rfkill,${utillinux}/bin/rfkill,g \
+      {} +
+  '';
+
+  installPhase = ''
+    mv usr $out
+    mv etc $out/
+  '';
+}
diff --git a/pkgs/desktops/cinnamon/default.nix b/pkgs/desktops/cinnamon/default.nix
index e406da2b8e56..9405b2687ce6 100644
--- a/pkgs/desktops/cinnamon/default.nix
+++ b/pkgs/desktops/cinnamon/default.nix
@@ -12,6 +12,7 @@ lib.makeScope pkgs.newScope (self: with self; {
     installPhase = "mv svg $out/share/iso-flags-svg";
   });
 
+  blueberry = callPackage ./blueberry { };
   cinnamon-common = callPackage ./cinnamon-common { };
   cinnamon-control-center = callPackage ./cinnamon-control-center { };
   cinnamon-desktop = callPackage ./cinnamon-desktop { };
