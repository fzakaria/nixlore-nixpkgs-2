From: "MaxHearnden" <maxoscarhearnden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.libfuse3: add note explaining why tests are disabled
Date: Thu, 27 Apr 2023 23:03:19 +0000
Message-ID: <228618.patch.b91f1c662412@nixpkgs.nixlore.dev>
In-Reply-To: <228618@nixpkgs.nixlore.dev>
References: <228618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228618/commits/b91f1c662412279b07b12644de7c821838e549d3
X-GitHub-Login: MaxHearnden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 107dd6658406..da63b28f37f7 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2630,5 +2630,6 @@ self: super: {
     LLVM = pkgs.llvmPackages_13.libllvm;
   };
 
+  # libfuse3 fails to mount fuse file systems within the build environment
   libfuse3 = dontCheck super.libfuse3;
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
