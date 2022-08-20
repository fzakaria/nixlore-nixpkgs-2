From: "Dennis Gosnell" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/32] haskellPackages.ema: disable tests since they require ghc-9.2
Date: Sat, 20 Aug 2022 10:23:50 +0000
Message-ID: <187575.patch.547e2355ec60@nixpkgs.nixlore.dev>
In-Reply-To: <187575@nixpkgs.nixlore.dev>
References: <187575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187575/commits/547e2355ec60cfd9964b7135604fc0bde665e3af
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 5dd6c2084730..eeaf122dcd01 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2402,6 +2402,9 @@ self: super: {
     }))
   ];
 
+  # Tests require ghc-9.2.
+  ema = dontCheck super.ema;
+
   glirc = super.glirc.override {
     vty = self.vty_5_35_1;
   };
