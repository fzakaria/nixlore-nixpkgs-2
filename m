From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] nixos/pantheon: enable xdg desktop integration
Date: Mon, 18 Apr 2022 01:15:31 +0000
Message-ID: <169141.patch.b8f50e631ff2@nixpkgs.nixlore.dev>
In-Reply-To: <169141@nixpkgs.nixlore.dev>
References: <169141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169141/commits/b8f50e631ff20308e4235505ae67aaf954013c6f
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This prevents the embarrassing situation in https://github.com/NixOS/nixpkgs/pull/163828 from happening again.

(cherry picked from commit 65f9112d6b22b9fb38d77a20ec2d1387d7cfc92e)
---
 nixos/modules/services/x11/desktop-managers/pantheon.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/x11/desktop-managers/pantheon.nix b/nixos/modules/services/x11/desktop-managers/pantheon.nix
index 05ed07c82cc8..d722835a35b5 100644
--- a/nixos/modules/services/x11/desktop-managers/pantheon.nix
+++ b/nixos/modules/services/x11/desktop-managers/pantheon.nix
@@ -226,6 +226,7 @@ in
       # Settings from elementary-default-settings
       environment.etc."gtk-3.0/settings.ini".source = "${pkgs.pantheon.elementary-default-settings}/etc/gtk-3.0/settings.ini";
 
+      xdg.portal.enable = true;
       xdg.portal.extraPortals = with pkgs; [
         pantheon.elementary-files
         pantheon.elementary-settings-daemon
