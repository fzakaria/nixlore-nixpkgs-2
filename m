From: "Zane van Iperen" <zane@zanevaniperen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/gitea: init/migrate db in startup script
Date: Sun, 08 Aug 2021 09:01:32 +0000
Message-ID: <133102.patch.94301f94611e@nixpkgs.nixlore.dev>
In-Reply-To: <133102@nixpkgs.nixlore.dev>
References: <133102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133102/commits/94301f94611e058cf94da9a44ad43b32729456a3
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 99d8d553da44fb065f9cb8bb54e2e93b85417fab)
---
 nixos/modules/services/misc/gitea.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
index 84fa9bfb6b5f..4e8bb01e3d66 100644
--- a/nixos/modules/services/misc/gitea.nix
+++ b/nixos/modules/services/misc/gitea.nix
@@ -522,6 +522,9 @@ in
           (umask 027; gitea_setup)
         ''}
 
+        # run migrations/init the database
+        ${gitea}/bin/gitea migrate
+
         # update all hooks' binary paths
         ${gitea}/bin/gitea admin regenerate hooks
 
