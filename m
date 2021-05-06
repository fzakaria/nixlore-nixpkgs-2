From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/unbound: Coerce all single settings values to lists
Date: Thu, 06 May 2021 00:18:56 +0000
Message-ID: <121864.patch.2fc0588e6df4@nixpkgs.nixlore.dev>
In-Reply-To: <121864@nixpkgs.nixlore.dev>
References: <121864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121864/commits/2fc0588e6df4c218c76e15408fc397373285d843
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes composability much better, as it allows mixing single values
together without having to declare them as lists
---
 nixos/modules/services/networking/unbound.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
index a8747e244a9c..3b0096e20000 100644
--- a/nixos/modules/services/networking/unbound.nix
+++ b/nixos/modules/services/networking/unbound.nix
@@ -101,9 +101,10 @@ in {
 
           freeformType = let
             validSettingsPrimitiveTypes = oneOf [ int str bool float ];
-            validSettingsTypes = oneOf [ validSettingsPrimitiveTypes (listOf validSettingsPrimitiveTypes) ];
-            settingsType = (attrsOf validSettingsTypes);
-          in attrsOf (oneOf [ string settingsType (listOf settingsType) ])
+            coercedList = t: coercedTo t singleton (listOf t);
+            validSettingsTypes = coercedList validSettingsPrimitiveTypes;
+            settingsType = coercedList (attrsOf validSettingsTypes);
+          in attrsOf (oneOf [ string settingsType ])
               // { description = ''
                 unbound.conf configuration type. The format consist of an attribute
                 set of settings. Each settings can be either one value, a list of
