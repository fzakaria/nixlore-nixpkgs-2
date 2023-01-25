From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sway: simplify systemdSupport condition
Date: Wed, 25 Jan 2023 13:54:59 +0000
Message-ID: <212613.patch.0763113b3b49@nixpkgs.nixlore.dev>
In-Reply-To: <212613@nixpkgs.nixlore.dev>
References: <212613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212613/commits/0763113b3b49d9aea77624c5ac8c9fa8f1db8512
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sway is only available on linux and there systemd is available. No need
to overcomplicate things.
---
 pkgs/applications/window-managers/sway/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/sway/default.nix b/pkgs/applications/window-managers/sway/default.nix
index 6cfc55240222..fd5bc2e121fb 100644
--- a/pkgs/applications/window-managers/sway/default.nix
+++ b/pkgs/applications/window-managers/sway/default.nix
@@ -7,7 +7,7 @@
 # Used by the NixOS module:
 , isNixOS ? false
 , enableXWayland ? true, xorg
-, systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd, systemd
+, systemdSupport ? true
 , dbusSupport ? true
 , dbus
 , trayEnabled ? systemdSupport && dbusSupport
