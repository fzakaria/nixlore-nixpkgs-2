From: "skykanin" <3789764+skykanin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtkcord: Init at 0.0.4
Date: Sun, 28 Jun 2020 19:13:59 +0000
Message-ID: <91738.patch.ad2da1a15fe3@nixpkgs.nixlore.dev>
In-Reply-To: <91738@nixpkgs.nixlore.dev>
References: <91738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91738/commits/ad2da1a15fe31aa2a50dbca2964b3f39dab7da8a
X-GitHub-Login: skykanin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/gtkcord/default.nix    | 42 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/gtkcord/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/gtkcord/default.nix b/pkgs/applications/networking/instant-messengers/gtkcord/default.nix
new file mode 100644
index 000000000000..c861193b826d
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/gtkcord/default.nix
@@ -0,0 +1,42 @@
+{ makeDesktopItem, lib, buildGoModule, fetchFromGitHub, pkg-config, glib, go, gtk3, libhandy }:
+
+buildGoModule rec {
+  pname = "gtkcord";
+  version = "0.0.4";
+
+  src = fetchFromGitHub {
+    owner = "diamondburned";
+    repo = "gtkcord3";
+    rev = "v${version}";
+    sha256 = "0n9600s50zpx8kv89icrlxarm3633gnizg1sq1zpask8bbv2xnfd";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ glib gtk3 libhandy ];
+
+  # No upstream desktop file yet: https://github.com/diamondburned/gtkcord3/issues/77
+  desktopFile = makeDesktopItem {
+    name = pname;
+    desktopName = "gtkcord";
+    exec = "gtkcord3";
+    icon = "gtkcord3";
+    categories = "GTK;GNOME;Chat;";
+  };
+
+  postInstall = ''
+    install -Dt $out/share/applications/ "${desktopFile}"/share/applications/*
+    install -D "$src/logo.png" $out/share/icons/hicolor/256x256/apps/gtkcord3.png
+  '';
+
+  vendorSha256 = "0kzq8x0qcjr443ydj05s2f8ybszc2jzqa2annadp3hry8x2va2in";
+
+  subPackages = [ "." ];
+
+  meta = with lib; {
+    description = "Lightweight Discord client which uses GTK3 for the user interface";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ skykanin ];
+    homepage = "https://github.com/diamondburned/gtkcord3";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f81ae96b1e08..6765a022be7e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4056,6 +4056,8 @@ in
 
   gbenchmark = callPackage ../development/libraries/gbenchmark {};
 
+  gtkcord = callPackage ../applications/networking/instant-messengers/gtkcord { };
+
   gtkdatabox = callPackage ../development/libraries/gtkdatabox {};
 
   gtklick = callPackage ../applications/audio/gtklick {};
