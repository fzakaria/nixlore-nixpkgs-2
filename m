From: "Lana Black" <lanablack@amok.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whalebird: init at 4.4.1
Date: Sun, 25 Oct 2020 21:03:06 +0000
Message-ID: <101689.patch.c5b405851c32@nixpkgs.nixlore.dev>
In-Reply-To: <101689@nixpkgs.nixlore.dev>
References: <101689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101689/commits/c5b405851c3209db2ee5674da221afbdb550ed25
X-GitHub-Login: greydot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/whalebird/default.nix          | 53 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/applications/networking/whalebird/default.nix

diff --git a/pkgs/applications/networking/whalebird/default.nix b/pkgs/applications/networking/whalebird/default.nix
new file mode 100644
index 000000000000..c094af1d8c88
--- /dev/null
+++ b/pkgs/applications/networking/whalebird/default.nix
@@ -0,0 +1,53 @@
+{ appimageTools, fetchurl, lib, gsettings-desktop-schemas, gtk3
+, makeDesktopItem
+}:
+
+let
+  pname = "whalebird";
+  version = "4.4.1";
+
+  icon = fetchurl {
+    url = "https://raw.githubusercontent.com/h3poteto/whalebird-desktop/master/static/images/icon.png";
+    sha256 = "15i5jp1i0134acvh78f8x4dfdfm22sfr1j26cmih3haqlk0y694x";
+  };
+
+  desktopItem = makeDesktopItem {
+    name = pname;
+    exec = pname;
+    icon = icon;
+    desktopName = pname;
+    genericName = "Whalebird fediverse client";
+    categories = "Application";
+  };
+
+in appimageTools.wrapType2 rec {
+  name = "${pname}";
+  src = fetchurl {
+    url = "https://github.com/h3poteto/whalebird-desktop/releases/download/${version}/Whalebird-${version}-linux-x64.AppImage";
+    sha256 = "158nisk69yzkp5f681zrm2nj9zv1f6vrw93b8r9ry7dah34c94py";
+  };
+
+  profile = ''
+    export XDG_DATA_DIRS=${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}:$XDG_DATA_DIRS
+  '';
+
+  multiPkgs = null; # no 32bit needed
+  extraPkgs = pkgs:
+    appimageTools.defaultFhsEnvArgs.multiPkgs pkgs ++ (with pkgs; [ libdbusmenu ]);
+
+  extraInstallCommands = ''
+    mkdir "$out/share"
+    ln -s "${desktopItem}/share/applications" "$out/share/"
+  '';
+
+  meta = with lib; {
+    description = "Fediverse client application";
+    longDescription = ''
+      Whalebird is a client app for Mastodon, Pleroma, and Misskey, implemented in Typescript and Electron.
+    '';
+    homepage = "https://whalebird.social/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ greydot ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 066abf31ea47..7cf307abf677 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31945,6 +31945,8 @@ in
 
   websocketd = callPackage ../applications/networking/websocketd { };
 
+  whalebird = callPackage ../applications/networking/whalebird { };
+
   wikicurses = callPackage ../applications/misc/wikicurses {
     pythonPackages = python3Packages;
   };
