From: "Vladimir Pouzanov" <farcaller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Assert that fish configuration is enabled if any user has fish as their shell.
Date: Thu, 19 Jan 2023 16:30:38 +0000
Message-ID: <211603.patch.59296fbbc36a@nixpkgs.nixlore.dev>
In-Reply-To: <211603@nixpkgs.nixlore.dev>
References: <211603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211603/commits/59296fbbc36a51892dbe03f5663ee92de20dd494
X-GitHub-Login: farcaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suggested-By: matthiasbeyer
---
 nixos/modules/config/users-groups.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index 76092e738ebd..a727f8510f87 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -693,6 +693,16 @@ in {
               users.groups.${user.name} = {};
             '';
           }
+          {
+            assertion = (user.shell == pkgs.fish) -> (config.programs.fish.enable == true);
+            message = ''
+              users.users.${user.name}.shell is set to fish, but
+              programs.fish.enable is not true. This will cause the fish shell
+              to lack the basic nix directories in its PATH and might make
+              logging in as that user impossible. You can fix it with:
+              programs.fish.enable = true;
+            '';
+          }
         ]
     ));
 
