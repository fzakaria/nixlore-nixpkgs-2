From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/mautrix-whatsapp: set default homeserver address
Date: Sun, 03 Sep 2023 23:15:04 +0000
Message-ID: <253196.patch.5fc70937a127@nixpkgs.nixlore.dev>
In-Reply-To: <253196@nixpkgs.nixlore.dev>
References: <253196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253196/commits/5fc70937a127092c48645d6f5061c0be9d45c69a
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without one the bridge won't start.
Note: localhost:8448 is the default listening address of matrix-synapse.
---
 nixos/modules/services/matrix/mautrix-whatsapp.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/matrix/mautrix-whatsapp.nix b/nixos/modules/services/matrix/mautrix-whatsapp.nix
index 78d0b616d992e..7e568733b7b7d 100644
--- a/nixos/modules/services/matrix/mautrix-whatsapp.nix
+++ b/nixos/modules/services/matrix/mautrix-whatsapp.nix
@@ -14,6 +14,7 @@
 
   mkDefaults = lib.mapAttrsRecursive (n: v: lib.mkDefault v);
   defaultConfig = {
+    homeserver.address = "http://localhost:8448";
     appservice = {
       hostname = "[::]";
       port = appservicePort;
