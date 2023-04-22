From: "Tristan Cacqueray" <tdecacqu@redhat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] haskell.packages.ghc96.serialise: allow base-4.18
Date: Sat, 22 Apr 2023 14:55:54 +0000
Message-ID: <227629.patch.e08455e3d6dc@nixpkgs.nixlore.dev>
In-Reply-To: <227629@nixpkgs.nixlore.dev>
References: <227629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227629/commits/e08455e3d6dce4792c5473949100411e62bfd396
X-GitHub-Login: TristanCacqueray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
index 3c8daef39589..3e54915b3fb7 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
@@ -106,6 +106,7 @@ self: super: {
   # Forbids base >= 4.18, fix proposed: https://github.com/well-typed/cborg/pull/312
   cborg = assert !(self ? cborg_0_2_8_0); doJailbreak super.cborg;
   cborg-json = assert !(self ? cborg_0_2_5_0); doJailbreak super.cborg-json;
+  serialise = assert !(self ? serialise_0_2_6_0); doJailbreak super.serialise;
 
   #
   # Too strict bounds, waiting on Hackage release in nixpkgs
