From: "Sridhar Ratnakumar" <3998+srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Disable tests for ap-normalize
Date: Mon, 24 May 2021 04:37:17 +0000
Message-ID: <124224.patch.5dcef7d2a03a@nixpkgs.nixlore.dev>
In-Reply-To: <124224@nixpkgs.nixlore.dev>
References: <124224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124224/commits/5dcef7d2a03a64b24538bf052424c5cdfde88764
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index f293048e8179..440544be9283 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1949,5 +1949,8 @@ EOT
   # 2021-05-14: Testsuite is failing.
   # https://github.com/kcsongor/generic-lens/issues/133
   generic-optics = dontCheck super.generic-optics;
+  
+  # ap-normalize tests are broken on macOS: https://github.com/srid/emanote/issues/15#issuecomment-846722081
+  ap-normalize = dontCheck super.ap-normalize;
 
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
