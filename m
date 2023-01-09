From: "Tobias Happ" <tobias.happ@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cachix-agent: disable restartIfChanged
Date: Mon, 09 Jan 2023 14:30:14 +0000
Message-ID: <209884.patch.f51f73efc629@nixpkgs.nixlore.dev>
In-Reply-To: <209884@nixpkgs.nixlore.dev>
References: <209884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209884/commits/f51f73efc6292f16d787c306e13aceea86060310
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This prevents restarts when a cachix deployment is taking place which
would otherwise fail the deployment itself.
---
 nixos/modules/services/system/cachix-agent/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/system/cachix-agent/default.nix b/nixos/modules/services/system/cachix-agent/default.nix
index 11769d4e3095..d85e3e42ee22 100644
--- a/nixos/modules/services/system/cachix-agent/default.nix
+++ b/nixos/modules/services/system/cachix-agent/default.nix
@@ -64,6 +64,8 @@ in {
       # don't stop the service if the unit disappears
       unitConfig.X-StopOnRemoval = false;
 
+      restartIfChanged = false;
+
       serviceConfig = {
         # we don't want to kill children processes as those are deployments
         KillMode = "process";
