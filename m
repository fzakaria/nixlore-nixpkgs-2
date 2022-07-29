From: "Sergey Vinokurov" <serg.foo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/plasma5: fix activation
Date: Fri, 29 Jul 2022 20:51:35 +0000
Message-ID: <183800.patch.b3c526899298@nixpkgs.nixlore.dev>
In-Reply-To: <183800@nixpkgs.nixlore.dev>
References: <183800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183800/commits/b3c5268992983b9e55f1352de0c746416d7db971
X-GitHub-Login: sergv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/plasma5.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
index 0d17d136798c..2c7c32266354 100644
--- a/nixos/modules/services/x11/desktop-managers/plasma5.nix
+++ b/nixos/modules/services/x11/desktop-managers/plasma5.nix
@@ -98,7 +98,14 @@ let
     # Qt from doing this wackiness in the first place.
     trolltech_conf="''${XDG_CONFIG_HOME}/Trolltech.conf"
     if [ -e "$trolltech_conf" ]; then
-      ${getBin pkgs.gnused}/bin/sed -i "$trolltech_conf" -e '/nix\\store\|nix\/store/ d'
+      # Don't modify the config in-place with sed -i because it could be bind-mounted
+      # and sed -i would fail because it tries to rename its own tmp file into the original one.
+      # Renaming into bind-mounted file may fail on some systems.
+      tmp_path=$(mktemp "''${trolltech_conf}XXXXX")
+      ${getBin pkgs.gnused}/bin/sed "$trolltech_conf" -e '/nix\\store\|nix\/store/ d' >"$tmp_path"
+      cp "$tmp_path" "$trolltech_conf"
+      rm "$tmp_path"
+      unset -v tmp_path
     fi
 
     # Remove the kbuildsyscoca5 cache. It will be regenerated
