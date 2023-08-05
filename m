From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/netboot: fix eval on non x86_64 systems
Date: Sat, 05 Aug 2023 05:44:43 +0000
Message-ID: <247279.patch.831724726ba0@nixpkgs.nixlore.dev>
In-Reply-To: <247279@nixpkgs.nixlore.dev>
References: <247279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247279/commits/831724726ba052189092f52ae0774dd406d657bb
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgs is x86_64-linux, which makes the build on aarch64-linux i.e. fail.
---
 nixos/release.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/release.nix b/nixos/release.nix
index a915c36d1efe..1d95e7ce320a 100644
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
