From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] doas: refactor config generation
Date: Fri, 17 Mar 2023 10:04:31 +0000
Message-ID: <221625.patch.11b2493f91d6@nixpkgs.nixlore.dev>
In-Reply-To: <221625@nixpkgs.nixlore.dev>
References: <221625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221625/commits/11b2493f91d6ecb4778c4927fc97321e439e3a88
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to Ted Unangst, since doas evaluates rules in a last
matched manner, it is prudent to have the "permit root to do everything
without a password at the end of the file.

Source: https://flak.tedunangst.com/post/doas-mastery
---
 nixos/modules/security/doas.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/security/doas.nix b/nixos/modules/security/doas.nix
index 4d15ed9a8025..7f7d5e813635 100644
--- a/nixos/modules/security/doas.nix
+++ b/nixos/modules/security/doas.nix
@@ -266,15 +266,15 @@ in
             # completely replace the contents of this file, use
             # `environment.etc."doas.conf"`.
 
-            # "root" is allowed to do anything.
-            permit nopass keepenv root
-
             # extraRules
             ${concatStringsSep "\n" (lists.flatten (map mkRule cfg.extraRules))}
 
             # extraConfig
             ${cfg.extraConfig}
-          '';
+
+            # "root" is allowed to do anything.
+            permit nopass keepenv root
+         '';
           preferLocalBuild = true;
         }
         # Make sure that the doas.conf file is syntactically valid.
