From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix-daemon.nix: assert distributedBuilds and buildMachines!=[]
Date: Mon, 06 Jul 2020 05:50:26 +0000
Message-ID: <92415.patch.250885d0caed@nixpkgs.nixlore.dev>
In-Reply-To: <92415@nixpkgs.nixlore.dev>
References: <92415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92415/commits/250885d0caed9ab910e801d7a3c21d6f83d4cdae
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without distributedBuilds, you can’t use buildMachines flag.

Fixes #56593
---
 nixos/modules/services/misc/nix-daemon.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index 0b3d7f3f03c3..8441b063e966 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -439,6 +439,13 @@ in
 
   config = {
 
+    assertions = [
+      {
+        assertion = (!config.nix.distributedBuilds) && config.nix.buildMachines != [];
+        message = "You must set `nix.distributedBuilds = true` to use nix.buildMachines";
+      }
+    ];
+
     nix.binaryCachePublicKeys = [ "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=" ];
     nix.binaryCaches = [ "https://cache.nixos.org/" ];
 
