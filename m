From: "rewine" <lhongxu@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wio: remove
Date: Fri, 28 Apr 2023 02:22:09 +0000
Message-ID: <228632.patch.ce065287968d@nixpkgs.nixlore.dev>
In-Reply-To: <228632@nixpkgs.nixlore.dev>
References: <228632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228632/commits/ce065287968d7fbd7eadd455b46f81e911fc595e
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/wio/default.nix           | 68 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 1 insertion(+), 72 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/wio/default.nix

diff --git a/pkgs/applications/window-managers/wio/default.nix b/pkgs/applications/window-managers/wio/default.nix
deleted file mode 100644
index 86bbfd3dc72d..000000000000
--- a/pkgs/applications/window-managers/wio/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, alacritty
-, cage
-, cairo
-, libxkbcommon
-, makeWrapper
-, mesa
-, meson
-, ninja
-, pkg-config
-, udev
-, wayland
-, wayland-protocols
-, wlroots
-, xwayland
-}:
-
-stdenv.mkDerivation rec {
-  pname = "wio";
-  version = "0.pre+unstable=2021-06-27";
-
-  src = fetchFromGitHub {
-    owner = "museoa";
-    repo = pname;
-    rev = "e0b258777995055d69e61a0246a6a64985743f42";
-    sha256 = "sha256-8H9fOnZsNjjq9XvOv68F4RRglGNluxs5/jp/h4ROLiI=";
-  };
-
-  nativeBuildInputs = [
-    makeWrapper
-    meson
-    ninja
-    pkg-config
-  ];
-
-  buildInputs = [
-    cairo
-    libxkbcommon
-    mesa # for libEGL
-    udev
-    wayland
-    wayland-protocols
-    wlroots
-    xwayland
-  ];
-
-  postInstall = ''
-    wrapProgram $out/bin/wio \
-      --prefix PATH ":" "${lib.makeBinPath [ alacritty cage ]}"
-  '';
-
-  meta = with lib; {
-    homepage = "https://wio-project.org/";
-    description = "That Plan 9 feel, for Wayland";
-    longDescription = ''
-      Wio is a Wayland compositor for Linux and FreeBSD which has a similar look
-      and feel to plan9's rio.
-    '';
-    license = licenses.mit;
-    maintainers = with maintainers; [ AndersonTorres ];
-    inherit (wayland.meta) platforms;
-  };
-
-  passthru.providedSessions = [ "wio" ];
-}
-# TODO: factor Linux-specific options
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 55e7e3dd17ad..2d2fb1580b7a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1721,6 +1721,7 @@ mapAliases ({
   weechat-matrix-bridge = throw "'weechat-matrix-bridge' has been renamed to/replaced by 'weechatScripts.weechat-matrix-bridge'"; # Converted to throw 2022-02-22
   weighttp = throw "weighttp has been removed: abandoned by upstream"; # Added 2022-04-20
   whirlpool-gui = throw "whirlpool-gui has been removed as it depended on an insecure version of Electron"; # added 2022-02-08
+  wio = throw "wio has been removed from nixpkgs, it was unmaintained and required wlroots_0_14 at the time of removal"; # Added 2023-04-28
   wicd = throw "wicd has been removed as it is abandoned"; # Added 2021-09-11
   wineFull = throw "'wineFull' has been renamed to/replaced by 'winePackages.full'"; # Converted to throw 2022-02-22
   wineMinimal = throw "'wineMinimal' has been renamed to/replaced by 'winePackages.minimal'"; # Converted to throw 2022-02-22
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 82e27448e190..836487beb560 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34812,10 +34812,6 @@ with pkgs;
     electron = electron_19;
   };
 
-  wio = callPackage ../applications/window-managers/wio {
-    wlroots = wlroots_0_14;
-  };
-
   windowlab = callPackage ../applications/window-managers/windowlab { };
 
   windowmaker = callPackage ../applications/window-managers/windowmaker { };
