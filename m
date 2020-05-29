From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jl@lafuente.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sway: deterministic .desktop file
Date: Fri, 29 May 2020 15:40:26 +0000
Message-ID: <89179.patch.163e4d67297c@nixpkgs.nixlore.dev>
In-Reply-To: <89179@nixpkgs.nixlore.dev>
References: <89179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89179/commits/163e4d67297c667a397eb3b9a5da9db2d17e939c
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/sway/wrapper.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/window-managers/sway/wrapper.nix b/pkgs/applications/window-managers/sway/wrapper.nix
index fe78e1a9ff96..c883faef84f4 100644
--- a/pkgs/applications/window-managers/sway/wrapper.nix
+++ b/pkgs/applications/window-managers/sway/wrapper.nix
@@ -45,6 +45,11 @@ in symlinkJoin {
       --prefix PATH : "${swaybg}/bin" \
       ${optionalString withGtkWrapper ''"''${gappsWrapperArgs[@]}"''} \
       ${optionalString (extraOptions != []) "${concatMapStrings (x: " --add-flags " + x) extraOptions}"}
+
+    # Not possible to use substituteInPlace because is a symlink to the unwrapped derivation
+    substitute $out/share/wayland-sessions/sway.desktop $out/sway-tmp.desktop \
+      --replace "Exec=sway" "Exec=$out/bin/sway"
+    mv $out/sway-tmp.desktop $out/share/wayland-sessions/sway.desktop
   '';
 
   passthru.providedSessions = [ "sway" ];
