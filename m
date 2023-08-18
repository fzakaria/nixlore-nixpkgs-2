From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] g2o: split outputs
Date: Fri, 18 Aug 2023 19:32:31 +0000
Message-ID: <250016.patch.0ba4d72c5544@nixpkgs.nixlore.dev>
In-Reply-To: <250016@nixpkgs.nixlore.dev>
References: <250016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250016/commits/0ba4d72c554405ac693c472e23cff1d28d352dc1
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Paths in CMake files all appear to be stil correct with this patch.
---
 pkgs/development/libraries/g2o/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/g2o/default.nix b/pkgs/development/libraries/g2o/default.nix
index 0823100b1765..cc4339da982a 100644
--- a/pkgs/development/libraries/g2o/default.nix
+++ b/pkgs/development/libraries/g2o/default.nix
@@ -15,6 +15,7 @@ mkDerivation rec {
   # Removes a reference to gcc that is only used in a debug message
   patches = [ ./remove-compiler-reference.patch ];
 
+  outputs = [ "out" "dev" ];
   separateDebugInfo = true;
 
   nativeBuildInputs = [ cmake ];
