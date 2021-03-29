From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update nixos/modules/services/continuous-integration/hydra/default.nix
Date: Mon, 29 Mar 2021 07:42:07 +0000
Message-ID: <117925.patch.4fa6cfaee975@nixpkgs.nixlore.dev>
In-Reply-To: <117925@nixpkgs.nixlore.dev>
References: <117925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117925/commits/4fa6cfaee97593a69cd58f23b8c8ea2570c03d93
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../services/continuous-integration/hydra/default.nix    | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/hydra/default.nix b/nixos/modules/services/continuous-integration/hydra/default.nix
index 45fd05c70bd6..0103cd723d2f 100644
--- a/nixos/modules/services/continuous-integration/hydra/default.nix
+++ b/nixos/modules/services/continuous-integration/hydra/default.nix
@@ -281,11 +281,10 @@ in
       keep-derivations = true
 
 
-      ${optionalString (versionOlder (getVersion config.nix.package.out) "2.4pre") ''
-        # The default (`true') slows Nix down a lot since the build farm
-        # has so many GC roots.
-        gc-check-reachability = false
-      ''}
+    '' + optionalString (versionOlder (getVersion config.nix.package.out) "2.4pre") ''
+      # The default (`true') slows Nix down a lot since the build farm
+      # has so many GC roots.
+      gc-check-reachability = false
     '';
 
     systemd.services.hydra-init =
