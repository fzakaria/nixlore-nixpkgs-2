From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gitlab: fix unit test result display
Date: Mon, 03 Jul 2023 18:10:34 +0000
Message-ID: <241322.patch.60ae4d1faa7d@nixpkgs.nixlore.dev>
In-Reply-To: <241322@nixpkgs.nixlore.dev>
References: <241322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241322/commits/60ae4d1faa7dd8797b071a263e2652b68d238f60
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the update to GitLab 16 the puma worker needs `gzip` in it's PATH
in order to junit test results.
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
