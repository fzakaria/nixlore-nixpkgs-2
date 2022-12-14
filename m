From: "Bruno Inec" <contact@sweenu.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Apply suggestion
Date: Wed, 14 Dec 2022 16:32:29 +0000
Message-ID: <206099.patch.dbbb062d479e@nixpkgs.nixlore.dev>
In-Reply-To: <206099@nixpkgs.nixlore.dev>
References: <206099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206099/commits/dbbb062d479e938e662ba27f0edcebbad6518fe7
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aaron Andersen <aaron@fosslib.net>
---
 nixos/modules/services/mail/goeland.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/mail/goeland.nix b/nixos/modules/services/mail/goeland.nix
index 949ecfe91a4e..13092a65ed90 100644
--- a/nixos/modules/services/mail/goeland.nix
+++ b/nixos/modules/services/mail/goeland.nix
@@ -61,16 +61,13 @@ in
     };
     users.groups.goeland = { };
 
-    warnings =
-      if hasAttr "password" cfg.settings.email
-      then [
-        ''
-          It is not recommended to set the "services.goeland.settings.email.password"
-          option as it will be in cleartext in the Nix store.
-          Please use "services.goeland.settings.email.password_file" instead.
-        ''
-      ]
-      else [ ];
+    warnings = optionals (hasAttr "password" cfg.settings.email) [
+      ''
+        It is not recommended to set the "services.goeland.settings.email.password"
+        option as it will be in cleartext in the Nix store.
+        Please use "services.goeland.settings.email.password_file" instead.
+      ''
+    ];
   };
 
   meta.maintainers = with maintainers; [ sweenu ];
