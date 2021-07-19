From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: stop defaulting to group "nogroup" for users
Date: Mon, 19 Jul 2021 18:33:42 +0000
Message-ID: <130649.patch.80d6dc194a88@nixpkgs.nixlore.dev>
In-Reply-To: <130649@nixpkgs.nixlore.dev>
References: <130649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130649/commits/80d6dc194a88ff96640706c826319e65c71928cd
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Separate users shouldn't accidentally share files via the "nogroup"
group, so stop using it by default.

With this change we force the (human) user to think about which group a
new (NixOS) user should belong to since "nogroup" is seldomly the right
choice.
---
 nixos/modules/config/users-groups.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index 567a8b6f3b97..5033240132ab 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -123,7 +123,9 @@ let
       group = mkOption {
         type = types.str;
         apply = x: assert (builtins.stringLength x < 32 || abort "Group name '${x}' is longer than 31 characters which is not allowed!"); x;
-        default = "nogroup";
+        # not defaulting to "nogroup" to prevent accidentally sharing files
+        # across users
+        #default = "nogroup";
         description = "The user's primary group.";
       };
 
