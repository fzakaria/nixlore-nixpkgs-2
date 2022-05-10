From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] infobar: drop
Date: Tue, 10 May 2022 20:40:57 +0000
Message-ID: <172383.patch.bb38235dc683@nixpkgs.nixlore.dev>
In-Reply-To: <172383@nixpkgs.nixlore.dev>
References: <172383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172383/commits/bb38235dc6835d83534d5265271ae35b5b36c1e4
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken since 2019-06-12
---
 .../audio/deadbeef/plugins/infobar.nix        | 34 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 2 files changed, 35 deletions(-)
 delete mode 100644 pkgs/applications/audio/deadbeef/plugins/infobar.nix

diff --git a/pkgs/applications/audio/deadbeef/plugins/infobar.nix b/pkgs/applications/audio/deadbeef/plugins/infobar.nix
deleted file mode 100644
index 3f62e73e7e46..000000000000
--- a/pkgs/applications/audio/deadbeef/plugins/infobar.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ lib, stdenv, fetchurl, pkg-config, deadbeef, gtk3, libxml2 }:
-
-stdenv.mkDerivation rec {
-  pname = "deadbeef-infobar-plugin";
-  version = "1.4";
-
-  src = fetchurl {
-    url = "https://bitbucket.org/dsimbiriatin/deadbeef-infobar/downloads/deadbeef-infobar-${version}.tar.gz";
-    sha256 = "0c9wh3wh1hdww7v96i8cy797la06mylhfi0880k8vwh88079aapf";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ deadbeef gtk3 libxml2 ];
-
-  buildFlags = [ "gtk3" ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/lib/deadbeef
-    cp gtk3/ddb_infobar_gtk3.so $out/lib/deadbeef
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    broken = true; # crashes DeaDBeeF and is abandoned (https://bitbucket.org/dsimbiriatin/deadbeef-infobar/issues/38/infobar-causes-deadbeef-180-to-crash)
-    description = "DeaDBeeF Infobar Plugin";
-    homepage = "https://bitbucket.org/dsimbiriatin/deadbeef-infobar";
-    license = licenses.gpl2Plus;
-    maintainers = [ maintainers.jtojnar ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d51b392fb00b..1062cf167f7d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25727,7 +25727,6 @@ with pkgs;
 
   deadbeefPlugins = {
     headerbar-gtk3 = callPackage ../applications/audio/deadbeef/plugins/headerbar-gtk3.nix { };
-    infobar = callPackage ../applications/audio/deadbeef/plugins/infobar.nix { };
     lyricbar = callPackage ../applications/audio/deadbeef/plugins/lyricbar.nix { };
     mpris2 = callPackage ../applications/audio/deadbeef/plugins/mpris2.nix { };
     statusnotifier = callPackage ../applications/audio/deadbeef/plugins/statusnotifier.nix { };
