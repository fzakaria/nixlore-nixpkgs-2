From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] nixos/lib/make-multi-disk-zfs-image.nix: remove unused binding
Date: Tue, 27 Sep 2022 02:23:56 +0000
Message-ID: <193132.patch.84bc9ff334a2@nixpkgs.nixlore.dev>
In-Reply-To: <193132@nixpkgs.nixlore.dev>
References: <193132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193132/commits/84bc9ff334a24e307b5e0ad7e177d1d26b2be812
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-multi-disk-zfs-image.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/nixos/lib/make-multi-disk-zfs-image.nix b/nixos/lib/make-multi-disk-zfs-image.nix
index 0a894c8b9888..f9046a485a7d 100644
--- a/nixos/lib/make-multi-disk-zfs-image.nix
+++ b/nixos/lib/make-multi-disk-zfs-image.nix
@@ -143,13 +143,6 @@ let
       properties
   );
 
-  featuresToProperties = features:
-    lib.listToAttrs
-      (builtins.map (feature: {
-        name = "feature@${feature}";
-        value = "enabled";
-      }) features);
-
   createDatasets =
     let
       datasetlist = lib.mapAttrsToList lib.nameValuePair datasets;
