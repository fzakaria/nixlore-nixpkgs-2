From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: Coerce all single settings values to lists
Date: Thu, 06 May 2021 01:17:15 +0000
Message-ID: <121864.c833155154@nixpkgs.nixlore.dev>
In-Reply-To: <121864@nixpkgs.nixlore.dev>
References: <121864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121864#issuecomment-833155154
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing for now, but for future reference, it would also be possible to allow only strings to be list-coerced with
```diff
diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
index 3b0096e2000..d754cb211ee 100644
--- a/nixos/modules/services/networking/unbound.nix
+++ b/nixos/modules/services/networking/unbound.nix
@@ -100,9 +100,8 @@ in {
         type = with types; submodule {
 
           freeformType = let
-            validSettingsPrimitiveTypes = oneOf [ int str bool float ];
             coercedList = t: coercedTo t singleton (listOf t);
-            validSettingsTypes = coercedList validSettingsPrimitiveTypes;
+            validSettingsTypes = oneOf [ int (coercedList str) bool float ];
             settingsType = coercedList (attrsOf validSettingsTypes);
           in attrsOf (oneOf [ string settingsType ])
               // { description = ''
```

The merging behavior can in general be modified greatly :)
