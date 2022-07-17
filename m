From: "Ankit Pandey" <pandeyan@grinnell.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Fix version import in package definition
Date: Sun, 17 Jul 2022 00:16:02 +0000
Message-ID: <181780.patch.afb1e98ec29c@nixpkgs.nixlore.dev>
In-Reply-To: <181780@nixpkgs.nixlore.dev>
References: <181780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181780/commits/afb1e98ec29c9cfdc2c660754e68f562692213cc
X-GitHub-Login: anpandey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/misc/navidrome/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/misc/navidrome/default.nix b/pkgs/servers/misc/navidrome/default.nix
index 57ca7c09e643..761154b305bd 100644
--- a/pkgs/servers/misc/navidrome/default.nix
+++ b/pkgs/servers/misc/navidrome/default.nix
@@ -5,7 +5,7 @@ with lib;
 
 buildGoModule rec {
   pname = "navidrome";
-  version = "v0.47.5";
+  version = import ./version.nix;
 
   # Can't use -trimpath because tests require accurate working dir.
   allowGoReference = true;
