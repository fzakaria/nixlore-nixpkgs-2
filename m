From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] nixos/lib/make-single-disk-zfs-image.nix: remove unused binding
Date: Tue, 27 Sep 2022 02:23:57 +0000
Message-ID: <193132.patch.dc4b44a2f3dc@nixpkgs.nixlore.dev>
In-Reply-To: <193132@nixpkgs.nixlore.dev>
References: <193132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193132/commits/dc4b44a2f3dc8682d6e56f204a6e782d43388b00
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-single-disk-zfs-image.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/nixos/lib/make-single-disk-zfs-image.nix b/nixos/lib/make-single-disk-zfs-image.nix
index 98150584fb3e..ef3b1c0e2842 100644
--- a/nixos/lib/make-single-disk-zfs-image.nix
+++ b/nixos/lib/make-single-disk-zfs-image.nix
@@ -131,15 +131,6 @@ let
       properties
   );
 
-  featuresToProperties = features:
-    lib.listToAttrs
-      (builtins.map
-        (feature: {
-          name = "feature@${feature}";
-          value = "enabled";
-        })
-        features);
-
   createDatasets =
     let
       datasetlist = lib.mapAttrsToList lib.nameValuePair datasets;
