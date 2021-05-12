From: "Jeffery Utter" <jeff@jeffutter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _1password: Fix Darwin Builds
Date: Wed, 12 May 2021 01:13:24 +0000
Message-ID: <122662.patch.360f43277f08@nixpkgs.nixlore.dev>
In-Reply-To: <122662@nixpkgs.nixlore.dev>
References: <122662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122662/commits/360f43277f08565fe08566a23f1ed73f9dc06674
X-GitHub-Login: jeffutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest update to 1.9.1 broke builds on darwin, due to some paths
changing in the unpacked darwin package.

This updates the darwin unpackPhase to use the updated path.
---
 pkgs/applications/misc/1password/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/1password/default.nix b/pkgs/applications/misc/1password/default.nix
index f45bff666cfa..afe15949ee82 100644
--- a/pkgs/applications/misc/1password/default.nix
+++ b/pkgs/applications/misc/1password/default.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
 
   unpackPhase = lib.optionalString stdenv.isDarwin ''
     xar -xf $src
-    zcat Payload | cpio -i
+    zcat op.pkg/Payload | cpio -i
   '';
 
   installPhase = ''
