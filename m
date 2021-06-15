From: "hqurve" <53281855+hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] Update nixos/modules/services/system/check-updates.nix
Date: Tue, 15 Jun 2021 20:03:29 +0000
Message-ID: <126987.patch.4214ea99c484@nixpkgs.nixlore.dev>
In-Reply-To: <126987@nixpkgs.nixlore.dev>
References: <126987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126987/commits/4214ea99c484169f8913bf8159bdb550f701c421
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/modules/services/system/check-updates.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/system/check-updates.nix b/nixos/modules/services/system/check-updates.nix
index db5ff6c80fb5..c7f4b54e434a 100644
--- a/nixos/modules/services/system/check-updates.nix
+++ b/nixos/modules/services/system/check-updates.nix
@@ -88,11 +88,11 @@ in {
         unset length
 
         if [ $? -eq 0 ]; then
-          if ! [ $incoming = $current ]; then
-            ${cfg.update-available-script}
-          else
+          if [ $incoming != $current ]; then
             unset incoming
             ${cfg.up-to-date-script}
+          else
+            ${cfg.update-available-script}
           fi
         else
           error=$incoming
