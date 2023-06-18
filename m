From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesonEmulatorHook: make error message agree with code
Date: Sun, 18 Jun 2023 22:17:19 +0000
Message-ID: <238484.patch.68bbccea5569@nixpkgs.nixlore.dev>
In-Reply-To: <238484@nixpkgs.nixlore.dev>
References: <238484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238484/commits/68bbccea556954e9ab286d6d8aeea7b4b4c7f55e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit fixes the error thrown by `mesonEmulatorHook` so it
agrees with the actual condition that was not met.

Discovered during this discussion:

  https://github.com/NixOS/nixpkgs/pull/238331#discussion_r1233305043
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 60667e7d4c69..fbd9343bffbf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5551,7 +5551,7 @@ with pkgs;
             '';
           };
         } ../development/tools/build-managers/meson/emulator-hook.sh
-    else throw "mesonEmulatorHook has to be in a conditional to check if the target binaries can be executed i.e. (!stdenv.buildPlatform.canExecute stdenv.hostPlatform)";
+    else throw "mesonEmulatorHook has to be in a conditional to check if the target binaries can be executed i.e. (!stdenv.buildPlatform.canExecute stdenv.targetPlatform)";
 
   meson-tools = callPackage ../misc/meson-tools { };
 
