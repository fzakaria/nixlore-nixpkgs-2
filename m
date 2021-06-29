From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/gnome: Do not enable metacity by default
Date: Tue, 29 Jun 2021 15:04:21 +0000
Message-ID: <128635.patch.8ed10a49fc76@nixpkgs.nixlore.dev>
In-Reply-To: <128635@nixpkgs.nixlore.dev>
References: <128635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128635/commits/8ed10a49fc766a1a1ae0a975817ac8458262b853
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did not realize this is not conditional on gnome-flashback being enabled.

Partially reverts https://github.com/NixOS/nixpkgs/pull/113957
---
 nixos/modules/services/x11/desktop-managers/gnome.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index c2a2ffec8625..73ed078729eb 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -222,12 +222,7 @@ in
       debug = mkEnableOption "gnome-session debug messages";
 
       flashback = {
-        enableMetacity = mkOption {
-          type = types.bool;
-          default = true;
-          example = "false";
-          description = "Whether to enable the standard Metacity GNOME flashback session.";
-        };
+        enableMetacity = mkEnableOption "the standard GNOME Flashback session with Metacity";
 
         customSessions = mkOption {
           type = types.listOf (types.submodule {
