From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mumble_overlay: absorb into mumble, fix
Date: Thu, 17 Aug 2023 16:01:27 +0000
Message-ID: <249762.patch.78d6b4b80c02@nixpkgs.nixlore.dev>
In-Reply-To: <249762@nixpkgs.nixlore.dev>
References: <249762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249762/commits/78d6b4b80c023274051f0cea10fdb585da318377
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mumble/default.nix             | 12 +++++++-
 .../networking/mumble/overlay.nix             | 30 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  9 ++----
 4 files changed, 15 insertions(+), 37 deletions(-)
 delete mode 100644 pkgs/applications/networking/mumble/overlay.nix

diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
index 76638e1b2e15..e7e255da0d4c 100644
--- a/pkgs/applications/networking/mumble/default.nix
+++ b/pkgs/applications/networking/mumble/default.nix
@@ -12,6 +12,8 @@
 , pipewireSupport ? true, pipewire
 , pulseSupport ? true, libpulseaudio
 , speechdSupport ? false, speechd
+# overlay stuff
+, mumble_i686 ? null, libGL, which, file
 }:
 
 let
@@ -72,9 +74,17 @@ let
 
     env.NIX_CFLAGS_COMPILE = lib.optionalString speechdSupport "-I${speechd}/include/speech-dispatcher";
 
-    postFixup = ''
+    postFixup = (lib.optionalString (mumble_i686 != null) ''
+      substituteInPlace $out/bin/mumble-overlay \
+        --replace /usr/lib32 ${mumble_i686}/lib
+    '') + ''
+      patchelf --add-needed ${libGL}/lib/libGL.so $out/lib/mumble/libmumbleoverlay.so
+
       wrapProgram $out/bin/mumble \
         --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath (lib.optional pulseSupport libpulseaudio ++ lib.optional pipewireSupport pipewire)}"
+
+      wrapProgram $out/bin/mumble-overlay \
+        --prefix PATH : "${lib.makeBinPath [ which file ]}"
     '';
   } source;
 
diff --git a/pkgs/applications/networking/mumble/overlay.nix b/pkgs/applications/networking/mumble/overlay.nix
deleted file mode 100644
index 72474d391477..000000000000
--- a/pkgs/applications/networking/mumble/overlay.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ stdenv, lib, which, file, mumble, mumble_i686
-}:
-
-let
-  binPath = lib.makeBinPath [ which file ];
-in stdenv.mkDerivation {
-  pname = "mumble-overlay";
-  version = mumble.version;
-
-  inherit (mumble) src;
-  patches = mumble.patches or [];
-
-  installPhase = ''
-    mkdir -p $out/lib
-    ln -s ${mumble}/lib/libmumble.so.1 $out/lib/
-
-    ${lib.optionalString (mumble_i686 != null) ''
-      mkdir -p $out/lib32
-      ln -s ${mumble_i686}/lib/libmumble.so.1 $out/lib32/
-    ''}
-
-    install -Dm755 scripts/mumble-overlay $out/bin/mumble-overlay
-    sed -i "s,/usr/lib,$out/lib,g" $out/bin/mumble-overlay
-    sed -i '2iPATH="${binPath}:$PATH"' $out/bin/mumble-overlay
-  '';
-
-  meta = {
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c6c74168ac27..4650a0cb6796 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1115,6 +1115,7 @@ mapAliases ({
   multimc = throw "multimc was removed from nixpkgs; use prismlauncher instead (see https://github.com/NixOS/nixpkgs/pull/154051 for more information)"; # Added 2022-01-08
   mumble_git = pkgs.mumble; # Added 2019-08-01
   murmur_git = pkgs.murmur; # Added 2019-08-01
+  mumble_overlay = pkgs.mumble;
   mutt-with-sidebar = mutt; # Added 2022-09-17
   mysql-client = hiPrio mariadb.client;
   mysql = mariadb; # moved from top-level 2021-03-14
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c606f76b1d5a..3d8e817ed81a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33827,14 +33827,11 @@ with pkgs;
       avahi = avahi-compat;
       jackSupport = config.mumble.jackSupport or false;
       speechdSupport = config.mumble.speechdSupport or false;
+      mumble_i686 = if stdenv.hostPlatform.system == "x86_64-linux"
+        then pkgsi686Linux.mumble
+        else null;
     }).mumble;
 
-  mumble_overlay = callPackage ../applications/networking/mumble/overlay.nix {
-    mumble_i686 = if stdenv.hostPlatform.system == "x86_64-linux"
-      then pkgsi686Linux.mumble
-      else null;
-  };
-
   mup = callPackage ../applications/audio/mup {
     autoreconfHook = buildPackages.autoreconfHook269;
   };
