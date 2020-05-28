From: "Malte Brandy" <malte.brandy@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.shh: Disable tests
Date: Thu, 28 May 2020 09:05:24 +0000
Message-ID: <89092.patch.3b3082aa4bc1@nixpkgs.nixlore.dev>
In-Reply-To: <89092@nixpkgs.nixlore.dev>
References: <89092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89092/commits/3b3082aa4bc18f165dd221a6a0bf7cc3f68f6163
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit feb3b2d55bc7d47ff1647119dd9f837e98608d66)
---
 pkgs/development/haskell-modules/configuration-nix.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 8be40425bef0..787ef6a2d621 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -690,4 +690,8 @@ self: super: builtins.intersectAttrs super {
   postgresql-typed = dontCheck super.postgresql-typed;
 
   hie-bios = dontCheck super.hie-bios;
+
+  # Tests disabled as recommended at https://github.com/luke-clifton/shh/issues/39
+  shh = dontCheck super.shh;
+
 }
