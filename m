From: "Adson Silva Cicilioti" <AdsonCicilioti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnomeExtensions.x11-gestures: can't find Touchegg
Date: Sat, 04 Dec 2021 13:01:47 +0000
Message-ID: <148577.patch.1bb595d61d75@nixpkgs.nixlore.dev>
In-Reply-To: <148577@nixpkgs.nixlore.dev>
References: <148577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148577/commits/1bb595d61d754165dc819fb7b6df36ec0a3b5ba6
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d205f7e6af01f522d55acf133e362a8ad32b9682)
---
 pkgs/desktops/gnome/extensions/extensionOverrides.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
index f8de7d7c77f7..357c3a73a513 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverrides.nix
+++ b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
@@ -53,7 +53,8 @@ super: lib.trivial.pipe super [
     # Extension can't find Touchegg
     # https://github.com/NixOS/nixpkgs/issues/137621
     postPatch = ''
-      substituteInPlace "src/touchegg/ToucheggConfig.js" --replace "GLib.build_filenamev([GLib.DIR_SEPARATOR_S, 'usr', 'share', 'touchegg', 'touchegg.conf'])" "'${touchegg}/share/touchegg/touchegg.conf'"
+      substituteInPlace "src/touchegg/ToucheggConfig.js" \
+        --replace "GLib.build_filenamev([GLib.DIR_SEPARATOR_S, 'usr', 'share', 'touchegg', 'touchegg.conf'])" "'${touchegg}/share/touchegg/touchegg.conf'"
     '';
   }))
 ]
