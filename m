From: "Xavier Lambein" <xlambein@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] google-cloud-sdk: simplify `toNixPlatform` implementation
Date: Sun, 21 Aug 2022 21:48:18 +0000
Message-ID: <187793.patch.48d8b7fe412e@nixpkgs.nixlore.dev>
In-Reply-To: <187793@nixpkgs.nixlore.dev>
References: <187793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187793/commits/48d8b7fe412e0da25ebc60b0a90d5958b7bf7016
X-GitHub-Login: xlambein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jonas Chevalier <zimbatm@zimbatm.com>
---
 pkgs/tools/admin/google-cloud-sdk/components.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/admin/google-cloud-sdk/components.nix b/pkgs/tools/admin/google-cloud-sdk/components.nix
index 1deaffcc114e..99069fe4fd9e 100644
--- a/pkgs/tools/admin/google-cloud-sdk/components.nix
+++ b/pkgs/tools/admin/google-cloud-sdk/components.nix
@@ -25,12 +25,10 @@ let
   # Convert an archicecture + OS to a Nix platform
   toNixPlatform = arch: os:
     let
-      arch' = builtins.getAttr arch arches;
-      os' = builtins.getAttr os oses;
+      arch' = arches.${arch} or (throw "unsupported architecture '${arch}'");
+      os' = oses.${os} or (throw "unsupported OS '${os}'");
     in
-    if (builtins.hasAttr arch arches && builtins.hasAttr os oses)
-    then "${arch'}-${os'}"
-    else throw "unsupported architecture '${arch}' and/or os '${os}'";
+    "${arch'}-${os'}";
 
   # All architectures that are supported
   allArches = builtins.attrValues arches;
