From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/21] haskellPackages.discord-haskell: unbreak
Date: Sat, 05 Jun 2021 13:21:42 +0000
Message-ID: <125795.patch.6acaf5e343bb@nixpkgs.nixlore.dev>
In-Reply-To: <125795@nixpkgs.nixlore.dev>
References: <125795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125795/commits/6acaf5e343bb70cb07516143fb9982f78d33d709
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
