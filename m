From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flake.nix: simplify forAllSystems
Date: Fri, 09 Sep 2022 16:57:34 +0000
Message-ID: <190527.patch.5c94846c1d36@nixpkgs.nixlore.dev>
In-Reply-To: <190527@nixpkgs.nixlore.dev>
References: <190527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190527/commits/5c94846c1d36ac5a0d37f1e9097a4c227ce24b40
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/flake.nix b/flake.nix
index 8c0403adc4a3..b02d10247856 100644
--- a/flake.nix
+++ b/flake.nix
@@ -11,8 +11,7 @@
 
       lib = import ./lib;
 
-      forAllSystems = f: lib.genAttrs lib.systems.flakeExposed (system: f system);
-
+      forAllSystems = lib.genAttrs lib.systems.flakeExposed;
     in
     {
       lib = lib.extend (final: prev: {
