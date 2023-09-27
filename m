From: "Kiran Ostrolenk" <kiran@ostrolenk.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] regreet: fix user group in tmpfiles rules
Date: Wed, 27 Sep 2023 21:01:29 +0000
Message-ID: <257719.patch.eb2c136196b9@nixpkgs.nixlore.dev>
In-Reply-To: <257719@nixpkgs.nixlore.dev>
References: <257719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257719/commits/eb2c136196b982ace64b802d0a300b911e9a4265
X-GitHub-Login: CardboardTurkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prior to this commit the derivation assumed a user's primary group has
the same name as the user themselves. This is standard on linux but not
necessary (and indeed I believe not the default on NixOS).

Closes #232184
---
 nixos/modules/programs/regreet.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/programs/regreet.nix b/nixos/modules/programs/regreet.nix
index f6c750a45bf5..640bc259573d 100644
--- a/nixos/modules/programs/regreet.nix
+++ b/nixos/modules/programs/regreet.nix
@@ -66,10 +66,10 @@ in
     };
 
     systemd.tmpfiles.rules = let
-      user = config.services.greetd.settings.default_session.user;
+      group = config.users.users.${config.services.greetd.settings.default_session.user}.group;
     in [
-      "d /var/log/regreet 0755 greeter ${user} - -"
-      "d /var/cache/regreet 0755 greeter ${user} - -"
+      "d /var/log/regreet 0755 greeter ${group} - -"
+      "d /var/cache/regreet 0755 greeter ${group} - -"
     ];
   };
 }
