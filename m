From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fragments: 1.5 -> 2.0
Date: Mon, 07 Feb 2022 19:26:38 +0000
Message-ID: <158500.patch.5dfb69781fda@nixpkgs.nixlore.dev>
In-Reply-To: <158500@nixpkgs.nixlore.dev>
References: <158500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158500/commits/5dfb69781fda6a6bd93a0669c7a0f46a70b48f68
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/p2p/fragments/default.nix      | 118 ++++++++++++------
 1 file changed, 80 insertions(+), 38 deletions(-)

diff --git a/pkgs/applications/networking/p2p/fragments/default.nix b/pkgs/applications/networking/p2p/fragments/default.nix
index 721f0ca259f0..361a7ad6e5f3 100644
--- a/pkgs/applications/networking/p2p/fragments/default.nix
+++ b/pkgs/applications/networking/p2p/fragments/default.nix
@@ -1,78 +1,120 @@
-{ lib
+{ rustPlatform
 , stdenv
+, lib
 , fetchFromGitLab
 , meson
-, vala
+, cmake
+, desktop-file-utils
 , ninja
+, automake
+, autoconf
+, libtool
+, libevent
+, openssl
+, zlib
 , pkg-config
-, wrapGAppsHook
-, desktop-file-utils
-, appstream-glib
-, python3
+, libgee
+, curl
+, vala
 , glib
+, python3
 , gtk3
 , libhandy
+, sqlite
+, dbus
+, gtk4
+, libadwaita
+, git
+, cargo
+, gettext
+, rustc
+, transmission
+, hicolor-icon-theme
 , libtransmission
 , libb64
-, libutp
-, miniupnpc
-, dht
-, libnatpmp
-, libevent
-, curl
-, openssl
-, zlib
+, wrapGAppsHook
 }:
 
-stdenv.mkDerivation rec {
+rustPlatform.buildRustPackage rec {
   pname = "fragments";
-  version = "1.5";
+  version = "2.0.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "World";
     repo = "Fragments";
     rev = version;
-    sha256 = "0x1kafhlgyi65l4w67c24r8mpvasg3q3c4wlgnjc9sxvp6ki7xbn";
+    fetchSubmodules = true;
+    sha256 = "sha256-3/v+MK7Zzn2tnUOe5cW35I5nJ+EsMUaqzTr25EloJ/k=";
   };
 
-  patches = [
-    # Fix dependency resolution
-    ./dependency-resolution.patch
-  ];
+  cargoSha256 = "sha256-Js1UOPIegmQ8rJSPRen1knv0ngoVZXgAHsMbsm0tLcM=";
 
   nativeBuildInputs = [
+    autoconf
+    automake
+    cmake
+    desktop-file-utils
+    libtool
     meson
-    vala
-    ninja
     pkg-config
-    wrapGAppsHook
-    desktop-file-utils
-    appstream-glib
     python3
+    vala
+    wrapGAppsHook
+    gettext
+    glib
+    ninja
   ];
 
   buildInputs = [
-    glib
+    meson
+    curl
     gtk3
-    libhandy
-    libtransmission
-    libb64
-    libutp
-    miniupnpc
-    dht
-    libnatpmp
+    hicolor-icon-theme
     libevent
-    curl
+    libgee
+    libhandy
     openssl
     zlib
+    libtransmission
+    libb64
+    sqlite
+    dbus
+    gtk4
+    libadwaita
+    git
+    rustc
+    cargo
   ];
 
+  # Don't use buildRustPackage phases, only use it for rust deps setup
+  configurePhase = null;
+  buildPhase = null;
+  doCheck = true;
+  checkPhase = null;
+  installPhase = null;
+
+  postPatch = ''
+    chmod +x build-aux/*
+    patchShebangs build-aux
+  '';
+
+  dontUseCmakeConfigure = true;
+
+  postInstall = ''
+    wrapProgram $out/bin/fragments \
+        --set PATH ${lib.makeBinPath [ transmission ]}
+  '';
+
   meta = with lib; {
-    homepage = "https://gitlab.gnome.org/World/Fragments";
-    description = "A GTK3 BitTorrent Client";
-    maintainers = with maintainers; [ angustrau ];
+    homepage = https://gitlab.gnome.org/World/Fragments;
+    description = "A GTK BitTorrent Client";
+    maintainers = with maintainers; [
+      onny
+      angustrau
+    ];
     license = licenses.gpl3Plus;
     platforms = platforms.linux;
   };
 }
+
