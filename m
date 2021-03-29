From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/hydra: gc-check-reachability no longer exists in nix 2.4
Date: Mon, 29 Mar 2021 07:42:06 +0000
Message-ID: <117925.patch.620fbc5e8a54@nixpkgs.nixlore.dev>
In-Reply-To: <117925@nixpkgs.nixlore.dev>
References: <117925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117925/commits/620fbc5e8a542e5f9d1c3810996b81d51f4f18d3
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixup! nixos/hydra: gc-check-reachability no longer exists in nix 2.4
---
 .../services/continuous-integration/hydra/default.nix    | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/hydra/default.nix b/nixos/modules/services/continuous-integration/hydra/default.nix
index 2206ac522e4a..45fd05c70bd6 100644
--- a/nixos/modules/services/continuous-integration/hydra/default.nix
+++ b/nixos/modules/services/continuous-integration/hydra/default.nix
@@ -280,9 +280,12 @@ in
       keep-outputs = true
       keep-derivations = true
 
-      # The default (`true') slows Nix down a lot since the build farm
-      # has so many GC roots.
-      gc-check-reachability = false
+
+      ${optionalString (versionOlder (getVersion config.nix.package.out) "2.4pre") ''
+        # The default (`true') slows Nix down a lot since the build farm
+        # has so many GC roots.
+        gc-check-reachability = false
+      ''}
     '';
 
     systemd.services.hydra-init =
