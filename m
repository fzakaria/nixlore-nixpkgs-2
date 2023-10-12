From: "Matthew_Cash" <matthew@matthew-cash.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/user-groups: fix environment.profiles using parameter expansion
Date: Thu, 12 Oct 2023 20:40:00 +0000
Message-ID: <260764.patch.9c24f502b725@nixpkgs.nixlore.dev>
In-Reply-To: <260764@nixpkgs.nixlore.dev>
References: <260764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260764/commits/9c24f502b7250f6c4ea3ab8c2222e65b3de3b381
X-GitHub-Login: MatthewCash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/users-groups.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index f11a1f82fc2c..71f96f87f2ce 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -702,7 +702,8 @@ in {
 
     environment.profiles = [
       "$HOME/.nix-profile"
-      "\${XDG_STATE_HOME:-$HOME/.local/state}/nix/profile"
+      "\${XDG_STATE_HOME}/nix/profile"
+      "$HOME/.local/state/nix/profile"
       "/etc/profiles/per-user/$USER"
     ];
 
