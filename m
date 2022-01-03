From: "Michael Livshin" <repo@cmm.kakpryg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deadbeef/plugins: add the gnome-mmkeys plugin
Date: Mon, 03 Jan 2022 16:07:30 +0000
Message-ID: <153352.patch.508fdd63ca2c@nixpkgs.nixlore.dev>
In-Reply-To: <153352@nixpkgs.nixlore.dev>
References: <153352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153352/commits/508fdd63ca2c296b43f46feaea9e297deefccb35
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/deadbeef/plugins/gnome-mmkeys.nix   | 24 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/applications/audio/deadbeef/plugins/gnome-mmkeys.nix

diff --git a/pkgs/applications/audio/deadbeef/plugins/gnome-mmkeys.nix b/pkgs/applications/audio/deadbeef/plugins/gnome-mmkeys.nix
new file mode 100644
index 000000000000..fc42e19478c4
--- /dev/null
+++ b/pkgs/applications/audio/deadbeef/plugins/gnome-mmkeys.nix
@@ -0,0 +1,24 @@
+{ lib, stdenv, fetchurl, pkg-config, deadbeef, glib }:
+
+stdenv.mkDerivation {
+  pname = "deadbeef-gnome-mmkeys";
+  version = "2019-03-16";
+
+  src = fetchurl {
+    url = "https://github.com/zhanghai/deadbeef-gnome-mmkeys/archive/895deabd56405cdc71a93418ffb101bb5e35dcfe.tar.gz";
+    sha256 = "08vwsriazpwk4dy9p2if217rfwy69cbbaw6a3zky1g3hbvmfplk8";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ deadbeef glib ];
+
+  installPhase = "make install INSTALL_DIR=$out/lib/deadbeef";
+
+  meta = with lib; {
+    description = "DeaDBeeF player GNOME (via DBus) multimedia keys plugin";
+    homepage = "https://github.com/zhanghai/deadbeef-gnome-mmkeys/";
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c64fa5fe5757..7537a8ecb71c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24808,6 +24808,7 @@ with pkgs;
     infobar = callPackage ../applications/audio/deadbeef/plugins/infobar.nix { };
     lyricbar = callPackage ../applications/audio/deadbeef/plugins/lyricbar.nix { };
     mpris2 = callPackage ../applications/audio/deadbeef/plugins/mpris2.nix { };
+    gnome-mmkeys = callPackage ../applications/audio/deadbeef/plugins/gnome-mmkeys.nix { };
     statusnotifier = callPackage ../applications/audio/deadbeef/plugins/statusnotifier.nix { };
   };
 
