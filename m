From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/90] haskellPackages.wide-word: lift constraint on hedgehog
Date: Mon, 28 Nov 2022 19:49:23 +0000
Message-ID: <203499.patch.1c3d8c4517e4@nixpkgs.nixlore.dev>
In-Reply-To: <203499@nixpkgs.nixlore.dev>
References: <203499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203499/commits/1c3d8c4517e44b5c828cc34fa8811487de20283e
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 56e4ecccceee..0212fd97e30b 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -135,6 +135,10 @@ self: super: {
   # https://github.com/cachix/cachix/pull/451
   cachix = appendPatch ./patches/cachix.patch super.cachix;
 
+  # Too strict upper bound on hedgehog
+  # https://github.com/erikd/wide-word/issues/71
+  wide-word = doJailbreak super.wide-word;
+
   # https://github.com/froozen/kademlia/issues/2
   kademlia = dontCheck super.kademlia;
 
