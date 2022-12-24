From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] haskell.packages.ghc90.ghc-api-compat: mark unbroken
Date: Sat, 24 Dec 2022 10:20:08 +0000
Message-ID: <207542.patch.e49235389aa1@nixpkgs.nixlore.dev>
In-Reply-To: <207542@nixpkgs.nixlore.dev>
References: <207542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207542/commits/e49235389aa1168e757b29390eb3aa56c1b60c2f
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
index 279acbeca15c..492f2f3b6e1e 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
@@ -172,4 +172,7 @@ self: super: {
   # Later versions only support GHC >= 9.2
   ghc-exactprint = self.ghc-exactprint_0_6_4;
   apply-refact = self.apply-refact_0_9_3_0;
+
+  # Only broken on GHC > 9.1
+  ghc-api-compat = doDistribute (markUnbroken super.ghc-api-compat);
 }
