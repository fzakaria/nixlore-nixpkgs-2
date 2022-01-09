From: "Anton" <fetsorn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarn2nix: mkYarnPackage: allow to override doDist
Date: Sun, 09 Jan 2022 21:12:32 +0000
Message-ID: <154186.patch.340e124d3688@nixpkgs.nixlore.dev>
In-Reply-To: <154186@nixpkgs.nixlore.dev>
References: <154186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154186/commits/340e124d368809dec50a3c8c7a7f51cfecc192a8
X-GitHub-Login: fetsorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

override `doDist` in the argument set
allows users to disable distPhase with `doDist = false`
---
 pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
index b0bf715e66e8..c6d2518cc4cf 100644
--- a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
+++ b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
@@ -349,7 +349,7 @@ in rec {
         runHook postInstall
       '';
 
-      doDist = true;
+      doDist = attrs.doDist or true;
 
       distPhase = attrs.distPhase or ''
         # pack command ignores cwd option
