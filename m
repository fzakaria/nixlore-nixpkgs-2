From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsLLVM.stdenv: use lld again
Date: Tue, 03 Aug 2021 18:30:36 +0000
Message-ID: <132571.patch.def52850ea35@nixpkgs.nixlore.dev>
In-Reply-To: <132571@nixpkgs.nixlore.dev>
References: <132571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132571/commits/def52850ea35e8b57111a25d747ed66bc9238df0
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR #122778 allowed the linker being chosen independently from useLLVM
which also affected pkgsLLVM where we were relying on this behavior.
For platform sets assembled from scratch useLLVM still implies
linker == "lld", however in the case of pkgsLLVM we update the current
platform via the set update operator which means that `linker` won't
be re-evaluated. Using ld.bfd with pkgsLLVM is okay to a certain extent,
but with C++ things begin to break.

We fix this by setting linker explicitly.
---
 pkgs/top-level/stage.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index a7905d0db299..b2e717fda67c 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -169,6 +169,7 @@ let
       # so we don't need to check hostPlatform != buildPlatform.
       crossSystem = stdenv.hostPlatform // {
         useLLVM = true;
+        linker = "lld";
       };
     };
 
