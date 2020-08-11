From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] nixos/ibus: add ibus portal if portals are enabled
Date: Tue, 11 Aug 2020 18:29:15 +0000
Message-ID: <95206.patch.6a0f658dcfde@nixpkgs.nixlore.dev>
In-Reply-To: <95206@nixpkgs.nixlore.dev>
References: <95206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95206/commits/6a0f658dcfde3ac40796d44ef48b0af0d79cbc7d
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 76f7fc1476cb046404b97a63cb861353d6097f16)
---
 nixos/modules/i18n/input-method/ibus.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/i18n/input-method/ibus.nix b/nixos/modules/i18n/input-method/ibus.nix
index da7e12baced2..437363d0ebd7 100644
--- a/nixos/modules/i18n/input-method/ibus.nix
+++ b/nixos/modules/i18n/input-method/ibus.nix
@@ -75,5 +75,9 @@ in
       QT_IM_MODULE = "ibus";
       XMODIFIERS = "@im=ibus";
     };
+
+    xdg.portal.extraPortals = mkIf xdg.portal.enable [
+      ibusPackage
+    ];
   };
 }
