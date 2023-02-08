From: =?utf-8?q?PedroHLC_=E2=98=AD?= <root@pedrohlc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos(steam): expose steam-gamescope
Date: Wed, 08 Feb 2023 17:42:21 +0000
Message-ID: <215343.patch.d7d9517f612b@nixpkgs.nixlore.dev>
In-Reply-To: <215343@nixpkgs.nixlore.dev>
References: <215343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215343/commits/d7d9517f612b2b2ef47076a3a4b786592124d886
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/steam.nix | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
index 53c2d910f3f9..9d2f1f211a4a 100644
--- a/nixos/modules/programs/steam.nix
+++ b/nixos/modules/programs/steam.nix
@@ -21,17 +21,20 @@ let
     }
   );
 
+  gamescopeSessionStarter =
+    pkgs.writeShellScriptBin "steam-gamescope" ''
+    ${let
+      exports = builtins.attrValues (builtins.mapAttrs (n: v: "export ${n}=${v}") cfg.gamescopeSession.env);
+    in
+      builtins.concatStringsSep "\n" exports}
+      gamescope --steam ${toString cfg.gamescopeSession.args} -- steam -tenfoot -pipewire-dmabuf
+  '';
+
   gamescopeSessionFile = (pkgs.writeTextDir "share/wayland-sessions/steam.desktop" ''
     [Desktop Entry]
     Name=Steam
     Comment=A digital distribution platform
-    Exec=${pkgs.writeShellScript "steam-gamescope" ''
-      ${let
-        exports = builtins.attrValues (builtins.mapAttrs (n: v: "export ${n}=${v}") cfg.gamescopeSession.env);
-      in
-        builtins.concatStringsSep "\n" exports}
-        gamescope --steam ${toString cfg.gamescopeSession.args} -- steam -tenfoot -pipewire-dmabuf
-    ''}
+    Exec=${gamescopeSessionStarter}/bin/steam-gamescope
     Type=Application
   '').overrideAttrs (_: { passthru.providedSessions = [ "steam" ]; });
 in
@@ -143,7 +146,7 @@ in
     environment.systemPackages = [
       cfg.package
       cfg.package.run
-    ];
+    ] ++ lib.optional cfg.gamescopeSession.enable gamescopeSessionStarter;
 
     networking.firewall = mkMerge [
       (mkIf cfg.remotePlay.openFirewall {
