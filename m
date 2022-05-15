From: "polyrtm" <33792615+polyrtm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] river: Add session file
Date: Sun, 15 May 2022 16:06:54 +0000
Message-ID: <173159.patch.411952f14834@nixpkgs.nixlore.dev>
In-Reply-To: <173159@nixpkgs.nixlore.dev>
References: <173159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173159/commits/411952f148348c54e062eb79a8d85c7235979dad
X-GitHub-Login: polyrtm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a desktop file to /share/wayland-sessions in order for this package to be used in displayManager.sessionPackages.
---
 pkgs/applications/window-managers/river/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/window-managers/river/default.nix b/pkgs/applications/window-managers/river/default.nix
index b1f80d102d2a..243bd87293a2 100644
--- a/pkgs/applications/window-managers/river/default.nix
+++ b/pkgs/applications/window-managers/river/default.nix
@@ -52,6 +52,8 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
     zig build -Drelease-safe -Dcpu=baseline ${lib.optionalString xwaylandSupport "-Dxwayland"} -Dman-pages --prefix $out install
+    mkdir -p $out/share/wayland-sessions
+    cp ./contrib/river.desktop $out/share/wayland-sessions
     runHook postInstall
   '';
 
@@ -60,6 +62,8 @@ stdenv.mkDerivation rec {
     See https://github.com/riverwm/river/blob/7ffa2f4b9e7abf7d152134f555373c2b63ccfc1d/river/main.zig#L56
   */
   installFlags = [ "DESTDIR=$(out)" ];
+  
+  passthru.providedSessions = [ "river" ];
 
   meta = with lib; {
     homepage = "https://github.com/ifreund/river";
