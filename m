From: "jmc-figueira" <jmc.figueira@campus.fct.unl.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] discord,discord-ptb,discord-canary: added variant with Wayland support (Ozone flags)
Date: Sun, 17 Oct 2021 21:48:10 +0000
Message-ID: <142031.patch.01aff6d19f65@nixpkgs.nixlore.dev>
In-Reply-To: <142031@nixpkgs.nixlore.dev>
References: <142031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142031/commits/01aff6d19f6518fad6166c6775f140f554ca5570
X-GitHub-Login: jmc-figueira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/discord/base.nix        |  9 ++++++---
 .../instant-messengers/discord/default.nix     |  5 ++++-
 pkgs/top-level/all-packages.nix                | 18 ++++++++++++++++++
 3 files changed, 28 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/base.nix b/pkgs/applications/networking/instant-messengers/discord/base.nix
index 2d67236c90eb..31a3251b4341 100644
--- a/pkgs/applications/networking/instant-messengers/discord/base.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/base.nix
@@ -5,7 +5,9 @@
 , libX11, libXScrnSaver, libXcomposite, libXcursor, libXdamage, libXext
 , libXfixes, libXi, libXrandr, libXrender, libXtst, libxcb, libxshmfence
 , mesa, nspr, nss, pango, systemd, libappindicator-gtk3, libdbusmenu
-, writeScript, common-updater-scripts
+, writeScript, common-updater-scripts,
+
+  useWayland ? false
 }:
 
 let
@@ -52,7 +54,8 @@ in stdenv.mkDerivation rec {
     wrapProgram $out/opt/${binaryName}/${binaryName} \
         "''${gappsWrapperArgs[@]}" \
         --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}/" \
-        --prefix LD_LIBRARY_PATH : ${libPath}:$out/opt/${binaryName}
+        --prefix LD_LIBRARY_PATH : ${libPath}:$out/opt/${binaryName} \
+        --add-flags "${lib.optionalString useWayland " --enable-features=UseOzonePlatform --ozone-platform=wayland"}"
 
     ln -s $out/opt/${binaryName}/${binaryName} $out/bin/
     # Without || true the install would fail on case-insensitive filesystems
@@ -63,7 +66,7 @@ in stdenv.mkDerivation rec {
   '';
 
   desktopItem = makeDesktopItem {
-    name = pname;
+    name = "${pname}${lib.optionalString useWayland " (Wayland)"}";
     exec = binaryName;
     icon = pname;
     inherit desktopName;
diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
index b499f01d88fd..dea00d68fdc1 100644
--- a/pkgs/applications/networking/instant-messengers/discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/default.nix
@@ -1,4 +1,4 @@
-{ branch ? "stable", pkgs }:
+{ branch ? "stable", useWayland ? false, pkgs }:
 let
   inherit (pkgs) callPackage fetchurl;
 in {
@@ -11,6 +11,7 @@ in {
       url = "https://dl.discordapp.net/apps/linux/${version}/discord-${version}.tar.gz";
       sha256 = "UTVKjs/i7C/m8141bXBsakQRFd/c//EmqqhKhkr1OOk=";
     };
+    inherit useWayland;
   };
   ptb = callPackage ./base.nix rec {
     pname = "discord-ptb";
@@ -21,6 +22,7 @@ in {
       url = "https://dl-ptb.discordapp.net/apps/linux/${version}/discord-ptb-${version}.tar.gz";
       sha256 = "1rlj76yhxjwwfmdln3azjr69hvfx1bjqdg9jhdn4fp6mlirkrcq4";
     };
+    inherit useWayland;
   };
   canary = callPackage ./base.nix rec {
     pname = "discord-canary";
@@ -31,5 +33,6 @@ in {
       url = "https://dl-canary.discordapp.net/apps/linux/${version}/discord-canary-${version}.tar.gz";
       sha256 = "087rzyivk0grhc73v7ldxxghks0n16ifrvpmk95vzaw99l9xv0v5";
     };
+    inherit useWayland;
   };
 }.${branch}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e32568306c09..d9a2984ecb6a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33007,16 +33007,34 @@ with pkgs;
     inherit pkgs;
   };
 
+  discord-wayland = import ../applications/networking/instant-messengers/discord {
+    branch = "stable";
+    inherit pkgs;
+    useWayland = true;
+  };
+
   discord-ptb = import ../applications/networking/instant-messengers/discord {
     branch = "ptb";
     inherit pkgs;
   };
 
+  discord-ptb-wayland = import ../applications/networking/instant-messengers/discord {
+    branch = "ptb";
+    inherit pkgs;
+    useWayland = true;
+  };
+
   discord-canary = import ../applications/networking/instant-messengers/discord {
     branch = "canary";
     inherit pkgs;
   };
 
+  discord-canary-wayland = import ../applications/networking/instant-messengers/discord {
+    branch = "canary";
+    inherit pkgs;
+    useWayland = true;
+  };
+
   golden-cheetah = libsForQt514.callPackage ../applications/misc/golden-cheetah {};
 
   linkchecker = callPackage ../tools/networking/linkchecker { };
