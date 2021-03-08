From: "John Bargman" <darthpjb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] (nixos/user-groups.nix) (bugfix)
Date: Mon, 08 Mar 2021 04:35:31 +0000
Message-ID: <115379.patch.b74736fc0080@nixpkgs.nixlore.dev>
In-Reply-To: <115379@nixpkgs.nixlore.dev>
References: <115379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115379/commits/b74736fc00804e3356a2746e6dc49b188f68b3e6
X-GitHub-Login: DarthPJB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

user.name is correctly honoured in creation of per-user profile directory
---
 nixos/modules/config/users-groups.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index a95763380986..27c5e4220880 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -578,10 +578,9 @@ in {
       };
     }) (filterAttrs (_: u: u.packages != []) cfg.users));
 
-    environment.profiles = [
-      "$HOME/.nix-profile"
-      "/etc/profiles/per-user/$USER"
-    ];
+    environment.profiles = [ "$HOME/.nix-profile" ]
+      ++ map (user: "/etc/profiles/per-user/${user.name}")
+      (builtins.attrValues cfg.users);
 
     assertions = [
       { assertion = !cfg.enforceIdUniqueness || (uidsAreUnique && gidsAreUnique);
