From: "Tristan Cacqueray" <tdecacqu@redhat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] haskell.packages.ghc96.cborg-json: allow base-4.18
Date: Sat, 22 Apr 2023 14:55:53 +0000
Message-ID: <227629.patch.ef8559d3f4c4@nixpkgs.nixlore.dev>
In-Reply-To: <227629@nixpkgs.nixlore.dev>
References: <227629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227629/commits/ef8559d3f4c4f69b6196ceeffb853a9dde82c9de
X-GitHub-Login: TristanCacqueray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
index a0777c3db3d4..3c8daef39589 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
@@ -103,6 +103,9 @@ self: super: {
 
   # Forbids base >= 4.18, fix proposed: https://github.com/sjakobi/newtype-generics/pull/25
   newtype-generics = assert !(self ? newtype-generics_0_6_2); doJailbreak super.newtype-generics;
+  # Forbids base >= 4.18, fix proposed: https://github.com/well-typed/cborg/pull/312
+  cborg = assert !(self ? cborg_0_2_8_0); doJailbreak super.cborg;
+  cborg-json = assert !(self ? cborg_0_2_5_0); doJailbreak super.cborg-json;
 
   #
   # Too strict bounds, waiting on Hackage release in nixpkgs
