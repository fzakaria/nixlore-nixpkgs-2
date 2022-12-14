From: "Bruno Inec" <contact@sweenu.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] add warning if not using password_file
Date: Wed, 14 Dec 2022 16:32:28 +0000
Message-ID: <206099.patch.edb6b1096601@nixpkgs.nixlore.dev>
In-Reply-To: <206099@nixpkgs.nixlore.dev>
References: <206099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206099/commits/edb6b1096601ec5553608e7ea6874a65ae9e5381
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/goeland.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/services/mail/goeland.nix b/nixos/modules/services/mail/goeland.nix
index c407ffafcf18..949ecfe91a4e 100644
--- a/nixos/modules/services/mail/goeland.nix
+++ b/nixos/modules/services/mail/goeland.nix
@@ -60,6 +60,17 @@ in
       isSystemUser = true;
     };
     users.groups.goeland = { };
+
+    warnings =
+      if hasAttr "password" cfg.settings.email
+      then [
+        ''
+          It is not recommended to set the "services.goeland.settings.email.password"
+          option as it will be in cleartext in the Nix store.
+          Please use "services.goeland.settings.email.password_file" instead.
+        ''
+      ]
+      else [ ];
   };
 
   meta.maintainers = with maintainers; [ sweenu ];
