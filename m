From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] librclone: fix build
Date: Fri, 07 Jul 2023 11:07:29 +0000
Message-ID: <242040.patch.7fe4f51562e8@nixpkgs.nixlore.dev>
In-Reply-To: <242040@nixpkgs.nixlore.dev>
References: <242040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242040/commits/7fe4f51562e8200b889a47dcf3f19c4445fc285d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `patches` introduced in https://github.com/NixOS/nixpkgs/pull/241863
lead to a `vendorSha256` mismatch if not also applied in librclone.
---
 pkgs/development/libraries/librclone/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/librclone/default.nix b/pkgs/development/libraries/librclone/default.nix
index 3b8bf83364c9..3c6a1f407f65 100644
--- a/pkgs/development/libraries/librclone/default.nix
+++ b/pkgs/development/libraries/librclone/default.nix
@@ -8,7 +8,7 @@ let
   ext = stdenv.hostPlatform.extensions.sharedLibrary;
 in buildGoModule rec {
   pname = "librclone";
-  inherit (rclone) version src vendorSha256;
+  inherit (rclone) version src patches vendorSha256;
 
   buildPhase = ''
     runHook preBuild
