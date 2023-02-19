From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] gmic-qt: Add gimp plug-in to passthru.tests
Date: Sun, 19 Feb 2023 17:02:46 +0000
Message-ID: <217187.patch.e00fa961ed33@nixpkgs.nixlore.dev>
In-Reply-To: <217187@nixpkgs.nixlore.dev>
References: <217187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217187/commits/e00fa961ed33e59510854b1c89c90d2fd62efcd4
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/gmic-qt/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/graphics/gmic-qt/default.nix b/pkgs/tools/graphics/gmic-qt/default.nix
index 098df04e545c..dc73849d148e 100644
--- a/pkgs/tools/graphics/gmic-qt/default.nix
+++ b/pkgs/tools/graphics/gmic-qt/default.nix
@@ -26,6 +26,7 @@
 , coreutils
 , jq
 , nix-update-script
+, gimpPlugins
 }:
 
 let
@@ -99,6 +100,10 @@ mkDerivation rec {
   '';
 
   passthru = {
+    tests = {
+      gimp-plugin = gimpPlugins.gmic;
+    };
+
     updateScript = nix-update-script { };
   };
 
