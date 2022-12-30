From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] binutils: gold is not available for riscv target
Date: Fri, 30 Dec 2022 05:44:17 +0000
Message-ID: <208318.patch.54362c797c75@nixpkgs.nixlore.dev>
In-Reply-To: <208318@nixpkgs.nixlore.dev>
References: <208318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208318/commits/54362c797c75c0926021f8302a4874175a39d623
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/binutils/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
index c1c7da574444..3d53c5122f00 100644
--- a/pkgs/development/tools/misc/binutils/default.nix
+++ b/pkgs/development/tools/misc/binutils/default.nix
@@ -1,5 +1,5 @@
 let
-  execFormatIsELF = platform: platform.parsed.kernel.execFormat.name == "elf";
+  withGold = platform: platform.parsed.kernel.execFormat.name == "elf" && !platform.isRiscV;
 in
 
 { stdenv
@@ -18,7 +18,7 @@ in
 , texinfo
 , zlib
 
-, enableGold ? execFormatIsELF stdenv.targetPlatform
+, enableGold ? withGold stdenv.targetPlatform
 , enableShared ? !stdenv.hostPlatform.isStatic
   # WARN: Enabling all targets increases output size to a multiple.
 , withAllTargets ? false
@@ -26,7 +26,7 @@ in
 
 # WARN: configure silently disables ld.gold if it's unsupported, so we need to
 # make sure that intent matches result ourselves.
-assert enableGold -> execFormatIsELF stdenv.targetPlatform;
+assert enableGold -> withGold stdenv.targetPlatform;
 
 
 let
