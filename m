From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cfdyndns: fix startAt by setting it to *:0/5 instead of 5 minutes
Date: Fri, 22 Oct 2021 13:58:03 +0000
Message-ID: <142572.patch.0719766deef1@nixpkgs.nixlore.dev>
In-Reply-To: <142572@nixpkgs.nixlore.dev>
References: <142572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142572/commits/0719766deef18b1b59275d2869b9e72d6d3aa19c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

5 minutes is invalid for startAt

(cherry picked from commit 2e4938eb6a7d594aa3884e903ac40270c5af2258)
---
 nixos/modules/services/misc/cfdyndns.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/cfdyndns.nix b/nixos/modules/services/misc/cfdyndns.nix
index 15af1f50da1d..5885617d7429 100644
--- a/nixos/modules/services/misc/cfdyndns.nix
+++ b/nixos/modules/services/misc/cfdyndns.nix
@@ -48,7 +48,7 @@ in
       description = "CloudFlare Dynamic DNS Client";
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
-      startAt = "5 minutes";
+      startAt = "*:0/5";
       serviceConfig = {
         Type = "simple";
         User = config.ids.uids.cfdyndns;
