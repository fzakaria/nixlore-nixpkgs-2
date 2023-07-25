From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] Revert "linux: manual-config: use a non-random path for $buildRoot"
Date: Tue, 25 Jul 2023 21:55:03 +0000
Message-ID: <245449.patch.479dd15b5f07@nixpkgs.nixlore.dev>
In-Reply-To: <245449@nixpkgs.nixlore.dev>
References: <245449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245449/commits/479dd15b5f076f48dc367c5d97e6ee13f80cd694
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit a695425e46a89a879fbe290a4ffa162c2b4a20c9.
---
 pkgs/os-specific/linux/kernel/manual-config.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 4a623fda9bec..6d1ad766d684 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -179,8 +179,7 @@ stdenv.mkDerivation ({
   configurePhase = ''
     runHook preConfigure
 
-    export buildRoot=$TMPDIR/kernel-buildroot
-    mkdir -p $buildRoot
+    export buildRoot=$(mktemp -d)
 
     echo "manual-config configurePhase buildRoot=$buildRoot pwd=$PWD"
 
