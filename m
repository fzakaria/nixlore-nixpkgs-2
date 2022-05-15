From: "boogewooge" <56923667+boogewooge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/dendrite: correct conflicting examples
Date: Sun, 15 May 2022 10:15:06 +0000
Message-ID: <173131.patch.c1812297d4cd@nixpkgs.nixlore.dev>
In-Reply-To: <173131@nixpkgs.nixlore.dev>
References: <173131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173131/commits/c1812297d4cdb13dbd64efc45e4c33d3bcc125c8
X-GitHub-Login: boogewooge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the same database name is used for two different databases in the SQLite examples.
---
 nixos/modules/services/misc/dendrite.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/dendrite.nix b/nixos/modules/services/misc/dendrite.nix
index 203c05e8311f..3ddfeac658f1 100644
--- a/nixos/modules/services/misc/dendrite.nix
+++ b/nixos/modules/services/misc/dendrite.nix
@@ -122,7 +122,7 @@ in
         options.app_service_api.database = {
           connection_string = lib.mkOption {
             type = lib.types.str;
-            example = "file:federationapi.db";
+            example = "file:appserviceapi.db";
             description = ''
               Database for the Appservice API.
             '';
