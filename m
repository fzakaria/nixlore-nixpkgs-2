From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/26] hyper-haskell: remove broken flag
Date: Wed, 17 Nov 2021 18:42:00 +0000
Message-ID: <146418.patch.65d105da1e6a@nixpkgs.nixlore.dev>
In-Reply-To: <146418@nixpkgs.nixlore.dev>
References: <146418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146418/commits/65d105da1e6a4275495666cf939405c59b4b4845
X-GitHub-Login: thielema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was incorrect: https://github.com/NixOS/nixpkgs/pull/142641#issuecomment-961757712
---
 pkgs/development/tools/haskell/hyper-haskell/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/tools/haskell/hyper-haskell/default.nix b/pkgs/development/tools/haskell/hyper-haskell/default.nix
index 331f78f7a1e2..2b3fb76903e5 100644
--- a/pkgs/development/tools/haskell/hyper-haskell/default.nix
+++ b/pkgs/development/tools/haskell/hyper-haskell/default.nix
@@ -49,8 +49,5 @@ in stdenvNoCC.mkDerivation rec {
     homepage = "https://github.com/HeinrichApfelmus/hyper-haskell";
     license = licenses.bsd3;
     maintainers = [ maintainers.rvl ];
-    # depends on electron-10.4.7 which is marked as insecure:
-    # https://github.com/NixOS/nixpkgs/pull/142641#issuecomment-957358476
-    broken = true;
   };
 }
