From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/34] lomiri.geonames: init at unstable 2019-02-14
Date: Mon, 04 Jan 2021 02:49:26 +0000
Message-ID: <108366.patch.793d78a5e50e@nixpkgs.nixlore.dev>
In-Reply-To: <108366@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366/commits/793d78a5e50eb05cbd70d7224862762bc0ac16bc
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/default.nix          |  1 +
 pkgs/desktops/lomiri/geonames/default.nix | 35 +++++++++++++++++++++++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/desktops/lomiri/geonames/default.nix

diff --git a/pkgs/desktops/lomiri/default.nix b/pkgs/desktops/lomiri/default.nix
index cf1c014b1848..da97dbdf0b79 100644
--- a/pkgs/desktops/lomiri/default.nix
+++ b/pkgs/desktops/lomiri/default.nix
@@ -6,5 +6,6 @@ let
     cmake-extras = callPackage ./cmake-extras { };
     libqtdbustest = callPackage ./libqtdbustest { };
     unity-api = callPackage ./unity-api { };
+    geonames = callPackage ./geonames { };
   };
 in makeScope libsForQt5.newScope packages
diff --git a/pkgs/desktops/lomiri/geonames/default.nix b/pkgs/desktops/lomiri/geonames/default.nix
new file mode 100644
index 000000000000..156114194cdc
--- /dev/null
+++ b/pkgs/desktops/lomiri/geonames/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, fetchbzr
+, gnome2, autoreconfHook, pkg-config
+, glib
+}:
+
+stdenv.mkDerivation rec {
+  pname = "geonames-unstable";
+  version = "2019-02-14";
+
+  # https://github.com/ubports/geonames is LFS-enabled, can't fetch
+  src = fetchbzr {
+    url = "lp:geonames";
+    rev = "29";
+    sha256 = "05jn4bbqma5q2zkxpdgk6jmvdxmjd5p6n58c5gmm244gd3aasznc";
+  };
+
+  postPatch = ''
+    mkdir m4
+    gtkdocize --copy
+  '';
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [ gnome2.gtk-doc autoreconfHook pkg-config ];
+
+  buildInputs = [ glib ];
+
+  meta = with stdenv.lib; {
+    description = "Parse and query the geonames database dump";
+    homepage = "https://github.com/ubports/geonames";
+    license = with licenses; [ gpl3Only cc-by-30 ];
+    maintainers = with maintainers; [ OPNA2608 ];
+    platforms = platforms.linux;
+  };
+}
