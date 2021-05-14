From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.scrypt: only supports x86
Date: Fri, 14 May 2021 08:43:04 +0000
Message-ID: <122961.patch.e6544e5806a0@nixpkgs.nixlore.dev>
In-Reply-To: <122961@nixpkgs.nixlore.dev>
References: <122961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122961/commits/e6544e5806a0591e1810e2c0658638439ff6bbda
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index c5d8b418b512..e32a5b360eee 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -772,4 +772,9 @@ self: super: builtins.intersectAttrs super {
       export HOME=$TMPDIR/home
     '';
   });
+
+  # https://github.com/informatikr/scrypt/issues/8
+  scrypt = overrideCabal super.scrypt {
+    platforms = pkgs.lib.platforms.x86;
+  };
 }
