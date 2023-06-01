From: "Gemini Lasswell" <gazally@runbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome.gnome-flashback: fix screen not locking when idle
Date: Thu, 01 Jun 2023 01:37:01 +0000
Message-ID: <235302.patch.48dcba928d19@nixpkgs.nixlore.dev>
In-Reply-To: <235302@nixpkgs.nixlore.dev>
References: <235302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235302/commits/48dcba928d19b137a9e2fa5fcf9a026acdc1b194
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Three autostarted desktop services are failing to start in the
gnome-flashback desktop manager service, leaving warnings in the log:

gnome-flashback-clipboard
gnome-flashback-idle-monitor
gnome-flashback-media-keys

Fix by only remove $out/libexec/gnome-flashback-metacity (which is
still not useful since we implement that ourselves) instead of the
entire $out/libexec.

The consequence of gnome-flashback-idle-monitor not running is that
the desktop manager does not get the message that the system is idle,
so the screen never dims or locks.

(cherry picked from commit 17c59fd8d50dd894248f9d975f75e5c91604fe01)
---
 pkgs/desktops/gnome/misc/gnome-flashback/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome/misc/gnome-flashback/default.nix b/pkgs/desktops/gnome/misc/gnome-flashback/default.nix
index 6bb3484ed24a..cfe0903cce7b 100644
--- a/pkgs/desktops/gnome/misc/gnome-flashback/default.nix
+++ b/pkgs/desktops/gnome/misc/gnome-flashback/default.nix
@@ -82,7 +82,7 @@ let
 
       rm -r $out/share/gnome-session
       rm -r $out/share/xsessions
-      rm -r $out/libexec
+      rm $out/libexec/gnome-flashback-metacity
     '';
 
     nativeBuildInputs = [
