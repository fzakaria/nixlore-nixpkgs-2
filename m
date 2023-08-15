From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] gccWithoutTargetLibc: weaken assertion from target!=host to target!=build
Date: Tue, 15 Aug 2023 08:58:02 +0000
Message-ID: <249301.patch.20b5f9cafec9@nixpkgs.nixlore.dev>
In-Reply-To: <249301@nixpkgs.nixlore.dev>
References: <249301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249301/commits/20b5f9cafec9dcca593150f4aa032bd8eb1e2b37
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gccWithoutTargetLibc is useful not only for building cross
compilers, but also for cross-building native compilers.  Let's
allow it to be used in that situation.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 243096f1275e..40c7a357332d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15701,7 +15701,7 @@ with pkgs;
   # The GCC used to build libc for the target platform. Normal gccs will be
   # built with, and use, that cross-compiled libc.
   gccWithoutTargetLibc =
-    assert stdenv.targetPlatform != stdenv.hostPlatform;
+    assert stdenv.targetPlatform != stdenv.buildPlatform;
     callPackage ({ gcc_major_version }: wrapCCWith {
       cc = (gccFun.override { inherit gcc_major_version; }) {
         # copy-pasted
