From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] top-level/release-haskell.nix: add agda packages and test to jobset
Date: Thu, 15 Jul 2021 10:39:07 +0000
Message-ID: <130263.patch.7d20323b117e@nixpkgs.nixlore.dev>
In-Reply-To: <130263@nixpkgs.nixlore.dev>
References: <130263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130263/commits/7d20323b117efe1821baaa12c2e2bc641c580568
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the agda compiler is updated via haskellPackages.Agda, we are
quite likely to cause regressions in agdaPackages when the language is
changed via compiler updates. Thus we should build agdaPackages (which
is very small) as part of the haskell-updates jobset and track if
basic agda functionality (compiler and standard library) is working.
---
 pkgs/top-level/release-haskell.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 5ca21134275d..151a415f4768 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -91,6 +91,9 @@ let
 
       tests.haskell = packagePlatforms pkgs.tests.haskell;
 
+      nixosTests.agda = (packagePlatforms pkgs.nixosTests).agda;
+      agdaPackages = packagePlatforms pkgs.agdaPackages;
+
       pkgsMusl.haskell.compiler = packagePlatforms pkgs.pkgsMusl.haskell.compiler // {
         # remove musl ghc865Binary since it is known to be broken and
         # causes an evaluation error on darwin.
