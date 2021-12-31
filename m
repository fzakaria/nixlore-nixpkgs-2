From: "Julien Moutinho" <julm+nixpkgs@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] security/wrappers: remove C compiler from the nixos/security.wrappers AppArmor profile
Date: Fri, 31 Dec 2021 14:13:42 +0000
Message-ID: <152940.patch.65e5ccc9f9a3@nixpkgs.nixlore.dev>
In-Reply-To: <152940@nixpkgs.nixlore.dev>
References: <152940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152940/commits/65e5ccc9f9a3487c21aefeee9ad72dfc25082a68
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0e5611e0bec892dfff082aea596d2f1e1ccd75a6)
---
 nixos/modules/security/wrappers/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
index a47de7e04f7a..66a47bcaab6c 100644
--- a/nixos/modules/security/wrappers/default.nix
+++ b/nixos/modules/security/wrappers/default.nix
@@ -244,8 +244,6 @@ in
     security.apparmor.includes."nixos/security.wrappers" = ''
       include "${pkgs.apparmorRulesFromClosure { name="security.wrappers"; } [
         securityWrapper
-        pkgs.stdenv.cc.cc
-        pkgs.stdenv.cc.libc
       ]}"
     '';
 
