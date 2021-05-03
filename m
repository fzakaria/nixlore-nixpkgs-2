From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 66/87] haskellPackages.llvm-hs: disable tests on non-x86_64
Date: Mon, 03 May 2021 21:39:48 +0000
Message-ID: <121627.patch.abf5583c5a96@nixpkgs.nixlore.dev>
In-Reply-To: <121627@nixpkgs.nixlore.dev>
References: <121627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121627/commits/abf5583c5a964f62142025c6c350842041791183
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should fix build on aarch64, see linked issue.
---
 pkgs/development/haskell-modules/configuration-common.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index f5d3472e7ac5..6f3114615b1d 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1846,4 +1846,10 @@ self: super: {
     doCheck = !pkgs.stdenv.hostPlatform.isAarch64;
   };
 
+  # Tests need to lookup target triple x86_64-unknown-linux
+  # https://github.com/llvm-hs/llvm-hs/issues/334
+  llvm-hs = overrideCabal super.llvm-hs {
+    doCheck = pkgs.stdenv.targetPlatform.system == "x86_64-linux";
+  };
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
