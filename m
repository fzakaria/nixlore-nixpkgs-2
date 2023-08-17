From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/21] gcc: patches: fix patch name
Date: Thu, 17 Aug 2023 08:56:13 +0000
Message-ID: <249707.patch.1b0ed9f81b35@nixpkgs.nixlore.dev>
In-Reply-To: <249707@nixpkgs.nixlore.dev>
References: <249707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249707/commits/1b0ed9f81b357f0ac7e383bb26014b441f7edfb1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/patches/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
index 76c6e876a0e8..79dbad30a0a9 100644
--- a/pkgs/development/compilers/gcc/patches/default.nix
+++ b/pkgs/development/compilers/gcc/patches/default.nix
@@ -187,7 +187,7 @@ optionals (is49 || is6) [
 
 # Obtain latest patch with ../update-mcfgthread-patches.sh
 ++ optional (atLeast6 && !atLeast13 && !withoutTargetLibc && targetPlatform.isMinGW && threadsCross.model == "mcf")
-  ./Added-mcf-thread-model-support-from-mcfgthread.patch
+  (./. + "/${majorVersion}/Added-mcf-thread-model-support-from-mcfgthread.patch")
 
 # Retpoline patches pulled from the branch hjl/indirect/gcc-4_9-branch (by H.J. Lu, the author of GCC upstream retpoline commits)
 ++ optionals is49
