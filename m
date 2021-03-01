From: "wunderbrick" <wunderbrick@lambdafuzz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] eww: init at unstable-2021-02-26
Date: Mon, 01 Mar 2021 19:40:14 +0000
Message-ID: <114777.patch.d1da6fe9af88@nixpkgs.nixlore.dev>
In-Reply-To: <114777@nixpkgs.nixlore.dev>
References: <114777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114777/commits/d1da6fe9af887910d63dc1f40fa5d6024f7eb956
X-GitHub-Login: wunderbrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 pkgs/applications/misc/eww/default.nix        | 45 +++++++++++++++++++
 .../misc/eww/nightly-rust-platform.nix        | 17 +++++++
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 70 insertions(+)
 create mode 100644 pkgs/applications/misc/eww/default.nix
 create mode 100644 pkgs/applications/misc/eww/nightly-rust-platform.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7953b58eefae..ab51644c6e28 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10784,4 +10784,10 @@
     github = "benneti";
     githubId = 11725645;
   };
+  wunderbrick = {
+    name = "Andrew Phipps";
+    email = "lambdafuzz@tutanota.com";
+    github = "wunderbrick";
+    githubId = 52174714;
+  };
 }
diff --git a/pkgs/applications/misc/eww/default.nix b/pkgs/applications/misc/eww/default.nix
new file mode 100644
index 000000000000..20ac3fad85a8
--- /dev/null
+++ b/pkgs/applications/misc/eww/default.nix
@@ -0,0 +1,45 @@
+{ lib, stdenv, callPackage
+, fetchFromGitHub, pkgconfig, rustPlatform
+, glib, cairo, pango
+, atk, gdk_pixbuf, gtk3-x11 
+}:
+
+let 
+  mkRustPlatform = callPackage ./nightly-rust-platform.nix {};
+  rustPlatform = mkRustPlatform { date = "2020-10-28"; channel = "nightly"; };
+in
+rustPlatform.buildRustPackage rec {
+  pname = "eww";
+  version = "unstable-2021-02-26";
+
+  src = fetchFromGitHub {
+    owner = "elkowar";
+    repo = "eww";
+    rev = "a18901f187ff850a21a24c0c59022c0a5382ffd9";
+    sha256 = "1sy3fzb64f242mfx2xy0ip9n4iqwab0w0ihfs2n9hpvxajzxfwc8";
+  };
+
+  cargoSha256 = "19ad9p40yacwlcmzvxdcdrfk01jdswkgncyb7hhvbv9c790m9slw";
+  verifyCargoDeps = true;
+
+  nativeBuildInputs = [ pkgconfig ];
+  buildInputs = [ glib pango cairo atk gdk_pixbuf gtk3-x11 ];
+
+  # For the files Cargo nightly will put in $HOME
+  preConfigure = ''
+    export HOME=$(mktemp -d)
+    '';
+
+  meta = with lib; {
+    homepage = "https://elkowar.github.io/eww/main/";
+    description = "ElKowar's widgeting system written in Rust";
+    longDescription = ''
+    Eww (ElKowar's Wacky Widgets, pronounced with sufficient amounts of disgust) is a widgeting system made in Rust, which lets you create your own widgets similarly to how you can in AwesomeWM. The key difference: it is independent of your window manager!
+
+    Configured in XML and themed using CSS, it is easy to customize and provides all the flexibility you need!
+    '';
+    license = licenses.mit;
+    maintainers = with maintainers; [ wunderbrick ];
+    platforms = platforms.unix;
+  };
+}
\ No newline at end of file
diff --git a/pkgs/applications/misc/eww/nightly-rust-platform.nix b/pkgs/applications/misc/eww/nightly-rust-platform.nix
new file mode 100644
index 000000000000..94f67aaec18b
--- /dev/null
+++ b/pkgs/applications/misc/eww/nightly-rust-platform.nix
@@ -0,0 +1,17 @@
+{ callPackage, fetchFromGitHub, makeRustPlatform }:
+
+{ date, channel }:
+
+let mozillaOverlay = fetchFromGitHub {
+      owner = "mozilla";
+      repo = "nixpkgs-mozilla";
+      rev = "8c007b60731c07dd7a052cce508de3bb1ae849b4";
+      sha256 = "1zybp62zz0h077zm2zmqs2wcg3whg6jqaah9hcl1gv4x8af4zhs6";
+    };
+    mozilla = callPackage "${mozillaOverlay.out}/package-set.nix" {};
+    rustSpecific = (mozilla.rustChannelOf { inherit date channel; }).rust;
+
+in makeRustPlatform {
+  cargo = rustSpecific;
+  rustc = rustSpecific;
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e42ed1a0a005..d2b013bdaf4c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22052,6 +22052,8 @@ in
 
   evilpixie = libsForQt5.callPackage ../applications/graphics/evilpixie { };
 
+  eww = callPackage ../applications/misc/eww { };
+
   exercism = callPackage ../applications/misc/exercism { };
 
   expenses = callPackage ../applications/misc/expenses { };
