From: "lasers" <lasers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cemu: 2.0-36 -> 2.0-39
Date: Fri, 19 May 2023 12:10:24 +0000
Message-ID: <231786.c1554479047@nixpkgs.nixlore.dev>
In-Reply-To: <231786@nixpkgs.nixlore.dev>
References: <231786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231786#issuecomment-1554479047
X-GitHub-Login: lasers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry. I'm a nix noob. I tried this.
```diff
diff --git a/pkgs/applications/emulators/cemu/default.nix b/pkgs/applications/emulators/cemu/default.nix
index 4a2b846..19dc659 100644
--- a/pkgs/applications/emulators/cemu/default.nix
+++ b/pkgs/applications/emulators/cemu/default.nix
@@ -23,7 +23,7 @@
 , wayland
 , wxGTK32
 , zarchive
-
+, gamemode
 , vulkan-loader
 
 , nix-update-script
@@ -80,6 +80,7 @@ stdenv.mkDerivation rec {
     "-DCMAKE_C_FLAGS_RELEASE=-DNDEBUG"
     "-DCMAKE_CXX_FLAGS_RELEASE=-DNDEBUG"
     "-DENABLE_VCPKG=OFF"
+    "-DENABLE_FERAL_GAMEMODE=ON"
 
     # PORTABLE:
     # "All data created and maintained by Cemu will be in the directory where the executable file is located"
@@ -92,6 +93,7 @@ stdenv.mkDerivation rec {
     rm -rf dependencies/imgui
     ln -s ${imgui}/include/imgui dependencies/imgui
     sed 's/\(EMULATOR_VERSION_SUFFIX\).*experimental.*/\1 "-${tag} (experimental)"/' -i src/Common/version.h
+    substituteInPlace dependencies/gamemode/lib/gamemode_client.h --replace "libgamemode.so.0" "${gamemode.lib}/lib/libgamemode.so.0"
   '';
 
   installPhase = ''

```
I then enabled Feral GameMode in Cemu... and relaunched... Started a game... I got...
```
❯ ./cemu/bin/cemu 

(cemu:210477): Gtk-CRITICAL **: 07:09:26.706: gtk_box_gadget_distribute: assertion 'size >= 0' failed in GtkScrollbar
GameMode ERROR: D-Bus error: Could not call method 'RegisterGame' on 'com.feralinteractive.GameMode': The name com.feralinteractive.GameMode was not provided by any .service files
```
