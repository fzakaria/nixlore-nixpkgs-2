From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/netboot: fix eval on non x86_64 systems
Date: Fri, 04 Aug 2023 20:20:15 +0000
Message-ID: <247204.patch.52a39dea6207@nixpkgs.nixlore.dev>
In-Reply-To: <247204@nixpkgs.nixlore.dev>
References: <247204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247204/commits/52a39dea62074a5d47001e86646f71dff78ffcad
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgs is x86_64-linux, which makes the build on aarch64-linux i.e. fail.
---
 nixos/release.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/release.nix b/nixos/release.nix
index 93ebe000fc00..27ea8083301b 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -120,7 +120,7 @@ let
       build = configEvaled.config.system.build;
       kernelTarget = configEvaled.pkgs.stdenv.hostPlatform.linux-kernel.target;
     in
-      pkgs.symlinkJoin {
+      configEvaled.pkgs.symlinkJoin {
         name = "netboot";
         paths = [
           build.netbootRamdisk
