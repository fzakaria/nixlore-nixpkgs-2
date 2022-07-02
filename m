From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] opensoldat: rename from soldat-unstable
Date: Sat, 02 Jul 2022 09:05:29 +0000
Message-ID: <179883.patch.0e8d956e34b8@nixpkgs.nixlore.dev>
In-Reply-To: <179883@nixpkgs.nixlore.dev>
References: <179883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179883/commits/0e8d956e34b8d56cda172209c51e32294ed7b06c
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream project was [renamed] which removes the ambiguity with
Soldat 1.7 as well as Soldat 2.

[renamed]: https://github.com/opensoldat/opensoldat/commit/0fec3d86afa15c6c99f3c4a925ca1c27e65970af
---
 pkgs/games/opensoldat/default.nix      | 91 ++++++++++++++++++++++++++
 pkgs/games/soldat-unstable/default.nix | 91 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 pkgs/top-level/all-packages.nix        |  4 +-
 4 files changed, 94 insertions(+), 93 deletions(-)
 create mode 100644 pkgs/games/opensoldat/default.nix
 delete mode 100644 pkgs/games/soldat-unstable/default.nix

diff --git a/pkgs/games/opensoldat/default.nix b/pkgs/games/opensoldat/default.nix
new file mode 100644
index 000000000000..625fc0dce5ae
--- /dev/null
+++ b/pkgs/games/opensoldat/default.nix
@@ -0,0 +1,91 @@
+{ lib, stdenv, fetchFromGitHub, fpc, zip, makeWrapper
+, SDL2, freetype, physfs, openal, gamenetworkingsockets
+, xorg, autoPatchelfHook, cmake
+}:
+
+let
+  base = stdenv.mkDerivation rec {
+    pname = "opensoldat-base";
+    version = "unstable-2021-09-05";
+
+    src = fetchFromGitHub {
+      name = "base";
+      owner = "opensoldat";
+      repo = "base";
+      rev = "6c74d768d511663e026e015dde788006c74406b5";
+      sha256 = "175gmkdccy8rnkd95h2zqldqfydyji1hfby8b1qbnl8wz4dh08mz";
+    };
+
+    nativeBuildInputs = [ zip ];
+
+    buildPhase = ''
+      sh create_smod.sh
+    '';
+
+    installPhase = ''
+      install -Dm644 soldat.smod -t $out/share/soldat
+      install -Dm644 client/play-regular.ttf -t $out/share/soldat
+    '';
+
+    meta = with lib; {
+      description = "Opensoldat's base game content";
+      license = licenses.cc-by-40;
+      platforms = platforms.all;
+      inherit (src.meta) homepage;
+    };
+  };
+
+in
+
+stdenv.mkDerivation rec {
+  pname = "opensoldat";
+  version = "unstable-2022-07-02";
+
+  src = fetchFromGitHub {
+    name = "opensoldat";
+    owner = "opensoldat";
+    repo = "opensoldat";
+    rev = "9574f5791b7993067f03d2df03d625908bc3762f";
+    sha256 = "0kyxzikd4ngx3nshjw0411x61zqq1b7l01lxw41rlcy4nad3r0vi";
+  };
+
+  nativeBuildInputs = [ fpc makeWrapper autoPatchelfHook cmake ];
+
+  cmakeFlags = [
+    "-DADD_ASSETS=OFF" # We provide base's smods via nix
+    "-DBUILD_GNS=OFF" # Don't build GameNetworkingSockets as an ExternalProject
+  ];
+
+  buildInputs = [ SDL2 freetype physfs openal gamenetworkingsockets ];
+  # TODO(@sternenseemann): set proper rpath via cmake, so we don't need autoPatchelfHook
+  runtimeDependencies = [ xorg.libX11 ];
+
+  # make sure soldat{,server} find their game archive,
+  # let them write their state and configuration files
+  # to $XDG_CONFIG_HOME/soldat/soldat{,server} unless
+  # the user specifies otherwise.
+  # TODO(@sternenseemann): rename config dir to opensoldat
+  postInstall = ''
+    for p in $out/bin/soldatserver $out/bin/soldat; do
+      configDir="\''${XDG_CONFIG_HOME:-\$HOME/.config}/soldat/$(basename "$p")"
+
+      wrapProgram "$p" \
+        --run "mkdir -p \"$configDir\"" \
+        --add-flags "-fs_portable 0" \
+        --add-flags "-fs_userpath \"$configDir\"" \
+        --add-flags "-fs_basepath \"${base}/share/soldat\""
+    done
+  '';
+
+  meta = with lib; {
+    description = "Opensoldat is a unique 2D (side-view) multiplayer action game";
+    license = [ licenses.mit base.meta.license ];
+    inherit (src.meta) homepage;
+    maintainers = [ maintainers.sternenseemann ];
+    platforms = [ "x86_64-linux" "i686-linux" ];
+    # portability currently mainly limited by fpc
+    # in nixpkgs which doesn't work on darwin,
+    # aarch64 and arm support should be possible:
+    # https://github.com/opensoldat/opensoldat/issues/45
+  };
+}
diff --git a/pkgs/games/soldat-unstable/default.nix b/pkgs/games/soldat-unstable/default.nix
deleted file mode 100644
index 625fc0dce5ae..000000000000
--- a/pkgs/games/soldat-unstable/default.nix
+++ /dev/null
@@ -1,91 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, fpc, zip, makeWrapper
-, SDL2, freetype, physfs, openal, gamenetworkingsockets
-, xorg, autoPatchelfHook, cmake
-}:
-
-let
-  base = stdenv.mkDerivation rec {
-    pname = "opensoldat-base";
-    version = "unstable-2021-09-05";
-
-    src = fetchFromGitHub {
-      name = "base";
-      owner = "opensoldat";
-      repo = "base";
-      rev = "6c74d768d511663e026e015dde788006c74406b5";
-      sha256 = "175gmkdccy8rnkd95h2zqldqfydyji1hfby8b1qbnl8wz4dh08mz";
-    };
-
-    nativeBuildInputs = [ zip ];
-
-    buildPhase = ''
-      sh create_smod.sh
-    '';
-
-    installPhase = ''
-      install -Dm644 soldat.smod -t $out/share/soldat
-      install -Dm644 client/play-regular.ttf -t $out/share/soldat
-    '';
-
-    meta = with lib; {
-      description = "Opensoldat's base game content";
-      license = licenses.cc-by-40;
-      platforms = platforms.all;
-      inherit (src.meta) homepage;
-    };
-  };
-
-in
-
-stdenv.mkDerivation rec {
-  pname = "opensoldat";
-  version = "unstable-2022-07-02";
-
-  src = fetchFromGitHub {
-    name = "opensoldat";
-    owner = "opensoldat";
-    repo = "opensoldat";
-    rev = "9574f5791b7993067f03d2df03d625908bc3762f";
-    sha256 = "0kyxzikd4ngx3nshjw0411x61zqq1b7l01lxw41rlcy4nad3r0vi";
-  };
-
-  nativeBuildInputs = [ fpc makeWrapper autoPatchelfHook cmake ];
-
-  cmakeFlags = [
-    "-DADD_ASSETS=OFF" # We provide base's smods via nix
-    "-DBUILD_GNS=OFF" # Don't build GameNetworkingSockets as an ExternalProject
-  ];
-
-  buildInputs = [ SDL2 freetype physfs openal gamenetworkingsockets ];
-  # TODO(@sternenseemann): set proper rpath via cmake, so we don't need autoPatchelfHook
-  runtimeDependencies = [ xorg.libX11 ];
-
-  # make sure soldat{,server} find their game archive,
-  # let them write their state and configuration files
-  # to $XDG_CONFIG_HOME/soldat/soldat{,server} unless
-  # the user specifies otherwise.
-  # TODO(@sternenseemann): rename config dir to opensoldat
-  postInstall = ''
-    for p in $out/bin/soldatserver $out/bin/soldat; do
-      configDir="\''${XDG_CONFIG_HOME:-\$HOME/.config}/soldat/$(basename "$p")"
-
-      wrapProgram "$p" \
-        --run "mkdir -p \"$configDir\"" \
-        --add-flags "-fs_portable 0" \
-        --add-flags "-fs_userpath \"$configDir\"" \
-        --add-flags "-fs_basepath \"${base}/share/soldat\""
-    done
-  '';
-
-  meta = with lib; {
-    description = "Opensoldat is a unique 2D (side-view) multiplayer action game";
-    license = [ licenses.mit base.meta.license ];
-    inherit (src.meta) homepage;
-    maintainers = [ maintainers.sternenseemann ];
-    platforms = [ "x86_64-linux" "i686-linux" ];
-    # portability currently mainly limited by fpc
-    # in nixpkgs which doesn't work on darwin,
-    # aarch64 and arm support should be possible:
-    # https://github.com/opensoldat/opensoldat/issues/45
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d9014d8384fa..4e42df16dace 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1283,6 +1283,7 @@ mapAliases ({
   smbclient = throw "'smbclient' has been renamed to/replaced by 'samba'"; # Converted to throw 2022-02-22
   smugline = throw "smugline has been removed from nixpkgs, as it's unmaintained and depends on deprecated libraries"; # Added 2020-11-04
   snack = throw "snack has been removed: broken for 5+ years"; # Added 2022-04-21
+  soldat-unstable = opensoldat; # Added 2022-07-02
   solr_8 = solr; # Added 2021-01-30
 
   # Added 2020-02-10
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d525f2e5da02..cface4ce24c7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32146,6 +32146,8 @@ with pkgs;
 
   openmw-tes3mp = libsForQt5.callPackage ../games/openmw/tes3mp.nix { };
 
+  opensoldat = callPackage ../games/opensoldat { };
+
   portmod = callPackage ../games/portmod { };
 
   tetrio-desktop = callPackage ../games/tetrio-desktop { };
@@ -32362,8 +32364,6 @@ with pkgs;
   solarus = libsForQt5.callPackage ../games/solarus { };
   solarus-quest-editor = libsForQt5.callPackage ../development/tools/solarus-quest-editor { };
 
-  soldat-unstable = callPackage ../games/soldat-unstable { };
-
   sollya = callPackage ../development/interpreters/sollya { };
 
   # You still can override by passing more arguments.
