From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/29] haskellPackages.discord-haskell: unbreak
Date: Sun, 06 Jun 2021 16:45:08 +0000
Message-ID: <125977.patch.683d06d4ae42@nixpkgs.nixlore.dev>
In-Reply-To: <125977@nixpkgs.nixlore.dev>
References: <125977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125977/commits/683d06d4ae42e6170a2f461bf21b452c1ab1ebb3
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index cc39fb4fd10f..4ef8828cb024 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1953,4 +1953,8 @@ EOT
   # https://github.com/HeinrichApfelmus/reactive-banana/issues/215
   reactive-banana = doJailbreak super.reactive-banana;
 
+  # Example executable doesn't compile
+  # https://github.com/aquarial/discord-haskell/issues/69
+  discord-haskell = setBuildTarget super.discord-haskell "lib:discord-haskell";
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
