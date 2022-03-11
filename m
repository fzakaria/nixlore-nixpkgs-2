From: =?utf-8?q?=D0=A1=D1=83=D1=85=D0=B0=D1=80=D0=B8=D0=BA?= <65870+suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ssb-patchbay: init at 8.1.0
Date: Fri, 11 Mar 2022 18:58:00 +0000
Message-ID: <163692.patch.b420440aa930@nixpkgs.nixlore.dev>
In-Reply-To: <163692@nixpkgs.nixlore.dev>
References: <163692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163692/commits/b420440aa9308a4a379f7047c2c462b40a1d49ab
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/ssb-patchbay/default.nix       | 54 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/applications/networking/ssb-patchbay/default.nix

diff --git a/pkgs/applications/networking/ssb-patchbay/default.nix b/pkgs/applications/networking/ssb-patchbay/default.nix
new file mode 100644
index 000000000000..c4275cbe5ffb
--- /dev/null
+++ b/pkgs/applications/networking/ssb-patchbay/default.nix
@@ -0,0 +1,54 @@
+{ appimageTools, symlinkJoin, lib, fetchurl, makeDesktopItem, gsettings-desktop-schemas, gtk3 }:
+
+let
+  pname = "ssb-patchbay";
+  version = "8.1.0";
+  name = "patchbay-${version}";
+
+  src = fetchurl {
+    url = "https://github.com/ssbc/patchbay/releases/download/v${version}/patchbay-Linux-${version}-x86_64.AppImage";
+    sha256 = "sha256-9PQsaXbgAiVMDrVW1QS0BmayPTN5QgodEY+HurpcNjI=";
+  };
+
+  binary = appimageTools.wrapType2 {
+    name = pname;
+    inherit src;
+    profile = ''
+      export LC_ALL=C.UTF-8
+      export XDG_DATA_DIRS=${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}:$XDG_DATA_DIRS
+    '';
+  };
+  # we only use this to extract the icon
+  appimage-contents = appimageTools.extractType2 {
+    inherit name src;
+  };
+
+  desktopItem = makeDesktopItem {
+    name = "patchbay";
+    exec = "${binary}/bin/patchbay";
+    icon = "patchbay";
+    comment = "Client for the decentralized social network Secure Scuttlebutt";
+    desktopName = "Patchwork";
+    genericName = "Patchwork";
+    categories = [ "Network" ];
+  };
+
+in
+  symlinkJoin {
+    inherit name;
+    paths = [ binary ];
+
+    postBuild = ''
+      mkdir -p $out/share/pixmaps/ $out/share/applications
+      cp ${appimage-contents}/patchbay.png $out/share/pixmaps
+      cp ${desktopItem}/share/applications/* $out/share/applications/
+    '';
+
+    meta = with lib; {
+      description = "An alternative Secure Scuttlebutt client interface that is fully compatible with Patchwork";
+      homepage = "https://www.scuttlebutt.nz/";
+      license = licenses.agpl3;
+      maintainers = with maintainers; [ asymmetric ninjatrappeur cyplo ];
+      platforms = [ "x86_64-linux" ];
+    };
+  }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2ee9ac9f9ed6..3ebc7487a754 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10132,6 +10132,8 @@ with pkgs;
 
   ssb-patchwork = callPackage ../applications/networking/ssb-patchwork { };
 
+  ssb-patchbay = callPackage ../applications/networking/ssb-patchbay { };
+
   ssdeep = callPackage ../tools/security/ssdeep { };
 
   ssh-ident = callPackage ../tools/networking/ssh-ident { };
