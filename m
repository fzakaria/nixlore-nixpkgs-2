From: "Asad Mehmood" <asad78611@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] breakpointHook: Allow use of breakpoint hook when cross-compiling
Date: Thu, 19 May 2022 10:30:42 +0000
Message-ID: <173604.patch.97b6ba55b909@nixpkgs.nixlore.dev>
In-Reply-To: <173604@nixpkgs.nixlore.dev>
References: <173604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173604/commits/97b6ba55b909e055988d3ab061014c61b07086ea
X-GitHub-Login: mehmooda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9d99d208f711..ee743c12ed79 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2789,7 +2789,7 @@ with pkgs;
 
   brutespray = callPackage ../tools/security/brutespray { };
 
-  breakpointHook = assert stdenv.isLinux;
+  breakpointHook = assert stdenv.buildPlatform.isLinux;
     makeSetupHook { } ../build-support/setup-hooks/breakpoint-hook.sh;
 
   btrfs-progs = callPackage ../tools/filesystems/btrfs-progs { };
