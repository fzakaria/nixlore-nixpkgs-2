From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gitlab: fix unit test result display
Date: Tue, 04 Jul 2023 16:57:58 +0000
Message-ID: <241524.patch.7fb263e88597@nixpkgs.nixlore.dev>
In-Reply-To: <241524@nixpkgs.nixlore.dev>
References: <241524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241524/commits/7fb263e885976d1ee90b37484056118161ec1201
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the update to GitLab 16 the puma worker needs `gzip` in it's PATH
in order to junit test results.

(cherry picked from commit 60ae4d1faa7dd8797b071a263e2652b68d238f60)
---
 nixos/modules/services/misc/gitlab.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index 8958d375b2b5..8967f7e1ddab 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -1644,6 +1644,7 @@ in {
         nodejs
         procps
         gnupg
+        gzip
       ];
       serviceConfig = {
         Type = "notify";
