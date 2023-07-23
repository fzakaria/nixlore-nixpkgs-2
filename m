From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] temporal-cli: Passthru nested drvs to make accessing them easier
Date: Sun, 23 Jul 2023 22:52:09 +0000
Message-ID: <245110.patch.a701898c4c53@nixpkgs.nixlore.dev>
In-Reply-To: <245110@nixpkgs.nixlore.dev>
References: <245110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245110/commits/a701898c4c5375550750ec9064f8fced62ecbc0a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 27df9441f99a75fe46272922a61f0c0eacd46177)
---
 pkgs/applications/networking/cluster/temporal-cli/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/cluster/temporal-cli/default.nix b/pkgs/applications/networking/cluster/temporal-cli/default.nix
index 72622d25c3c1..9671b4b304e9 100644
--- a/pkgs/applications/networking/cluster/temporal-cli/default.nix
+++ b/pkgs/applications/networking/cluster/temporal-cli/default.nix
@@ -75,6 +75,8 @@ symlinkJoin rec {
     tctl
   ];
 
+  passthru = { inherit tctl tctl-next; };
+
   meta = with lib; {
     description = "Temporal CLI";
     homepage = "https://temporal.io";
