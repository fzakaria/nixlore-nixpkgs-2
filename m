From: "1sixth" <1sixth@shinta.ro>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/polkit: set static gid for polkituser
Date: Fri, 17 Feb 2023 12:18:54 +0000
Message-ID: <216785.patch.e56db577a1f6@nixpkgs.nixlore.dev>
In-Reply-To: <216785@nixpkgs.nixlore.dev>
References: <216785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216785/commits/e56db577a1f69c02e80d8bc26d514c01a2c5cc61
X-GitHub-Login: 1sixth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

polkituser needs a group since https://github.com/NixOS/nixpkgs/pull/130522.
---
 nixos/modules/misc/ids.nix        | 2 +-
 nixos/modules/security/polkit.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index a434932497d9..108ab5d4f318 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -392,7 +392,7 @@ in
       tape = 25;
       video = 26;
       dialout = 27;
-      #polkituser = 28; # currently unused, polkitd doesn't need a group
+      polkituser = 28;
       utmp = 29;
       # ddclient = 30; # converted to DynamicUser = true
       davfs2 = 31;
diff --git a/nixos/modules/security/polkit.nix b/nixos/modules/security/polkit.nix
index de427ccb295b..903bbbcab072 100644
--- a/nixos/modules/security/polkit.nix
+++ b/nixos/modules/security/polkit.nix
@@ -113,7 +113,7 @@ in
       group = "polkituser";
     };
 
-    users.groups.polkituser = {};
+    users.groups.polkituser.gid = config.ids.gids.polkituser;
   };
 
 }
