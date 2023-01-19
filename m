From: "Vladimir Pouzanov" <farcaller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add support for the other shells
Date: Thu, 19 Jan 2023 16:30:39 +0000
Message-ID: <211603.patch.631b7f6f882b@nixpkgs.nixlore.dev>
In-Reply-To: <211603@nixpkgs.nixlore.dev>
References: <211603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211603/commits/631b7f6f882b05c2a5c35f088bfdd99ebbcbf1f3
X-GitHub-Login: farcaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/users-groups.nix | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index a727f8510f87..91d6c9026d8c 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -693,17 +693,20 @@ in {
               users.groups.${user.name} = {};
             '';
           }
-          {
-            assertion = (user.shell == pkgs.fish) -> (config.programs.fish.enable == true);
+        ] ++ (map (shell: {
+            assertion = (user.shell == pkgs.${shell}) -> (config.programs.${shell}.enable == true);
             message = ''
-              users.users.${user.name}.shell is set to fish, but
-              programs.fish.enable is not true. This will cause the fish shell
-              to lack the basic nix directories in its PATH and might make
+              users.users.${user.name}.shell is set to ${shell}, but
+              programs.${shell}.enable is not true. This will cause the ${shell}
+              shell to lack the basic nix directories in its PATH and might make
               logging in as that user impossible. You can fix it with:
-              programs.fish.enable = true;
+              programs.${shell}.enable = true;
             '';
-          }
-        ]
+          }) [
+          "fish"
+          "xonsh"
+          "zsh"
+        ])
     ));
 
     warnings =
