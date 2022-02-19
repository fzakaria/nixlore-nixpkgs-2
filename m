From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flashrom: Use `plugdev` group
Date: Sat, 19 Feb 2022 16:45:09 +0000
Message-ID: <160918.patch.17cbb4181532@nixpkgs.nixlore.dev>
In-Reply-To: <160918@nixpkgs.nixlore.dev>
References: <160918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160918/commits/17cbb41815321d37d9bcdd9529adaf78b9120a65
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/programs/flashrom.nix  | 4 ++--
 pkgs/tools/misc/flashrom/default.nix | 5 -----
 2 files changed, 2 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/programs/flashrom.nix b/nixos/modules/programs/flashrom.nix
index f026c2e31cda..a6bbdb508bb4 100644
--- a/nixos/modules/programs/flashrom.nix
+++ b/nixos/modules/programs/flashrom.nix
@@ -12,7 +12,7 @@ in
       default = false;
       description = ''
         Installs flashrom and configures udev rules for programmers
-        used by flashrom. Grants access to users in the "flashrom"
+        used by flashrom. Grants access to users in the "plugdev"
         group.
       '';
     };
@@ -21,6 +21,6 @@ in
   config = mkIf cfg.enable {
     services.udev.packages = [ pkgs.flashrom ];
     environment.systemPackages = [ pkgs.flashrom ];
-    users.groups.flashrom = { };
+    users.groups.plugdev = { };
   };
 }
diff --git a/pkgs/tools/misc/flashrom/default.nix b/pkgs/tools/misc/flashrom/default.nix
index dc42510998cd..5eb6495bf3da 100644
--- a/pkgs/tools/misc/flashrom/default.nix
+++ b/pkgs/tools/misc/flashrom/default.nix
@@ -38,11 +38,6 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  postPatch = ''
-    substituteInPlace util/z60_flashrom.rules \
-      --replace "plugdev" "flashrom"
-  '';
-
   makeFlags = [ "PREFIX=$(out)" "libinstall" ]
     ++ lib.optional jlinkSupport "CONFIG_JLINK_SPI=yes";
 
