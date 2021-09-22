From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/safeeyes: add `alsa-utils` for `aplay` to the service's path
Date: Wed, 22 Sep 2021 11:15:20 +0000
Message-ID: <138931.patch.693ccbac67ce@nixpkgs.nixlore.dev>
In-Reply-To: <138931@nixpkgs.nixlore.dev>
References: <138931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138931/commits/693ccbac67ceeb2cfee41529a5596ef6c528f286
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed in order to use the `audiblealert`-plugin which requires
`aplay` to be available to work.
---
 nixos/modules/services/misc/safeeyes.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/misc/safeeyes.nix b/nixos/modules/services/misc/safeeyes.nix
index 1e748195e41a..ed2dae69a9fe 100644
--- a/nixos/modules/services/misc/safeeyes.nix
+++ b/nixos/modules/services/misc/safeeyes.nix
@@ -32,6 +32,8 @@ in
       wantedBy = [ "graphical-session.target" ];
       partOf   = [ "graphical-session.target" ];
 
+      path = [ pkgs.alsa-utils ];
+
       startLimitIntervalSec = 350;
       startLimitBurst = 10;
       serviceConfig = {
