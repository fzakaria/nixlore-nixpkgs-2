From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] lib/systems/architectures: add nehalem
Date: Wed, 23 Nov 2022 14:03:12 +0000
Message-ID: <202526.patch.8e137824d636@nixpkgs.nixlore.dev>
In-Reply-To: <202526@nixpkgs.nixlore.dev>
References: <202526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202526/commits/8e137824d636380271a9bd2a278441aa116605fa
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not strictly required but better to have complete data.
---
 lib/systems/architectures.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/systems/architectures.nix b/lib/systems/architectures.nix
index ba3a571ed442..7e6315f75320 100644
--- a/lib/systems/architectures.nix
+++ b/lib/systems/architectures.nix
@@ -5,6 +5,7 @@ rec {
   features = rec {
     default        = x86-64-v2;
     # x86_64 Intel
+    nehalem        = [ "sse3" "ssse3" "sse4_1" "sse4_2"         "aes"                                    ];
     westmere       = [ "sse3" "ssse3" "sse4_1" "sse4_2"         "aes"                                    ];
     sandybridge    = [ "sse3" "ssse3" "sse4_1" "sse4_2"         "aes" "avx"                              ];
     ivybridge      = [ "sse3" "ssse3" "sse4_1" "sse4_2"         "aes" "avx"                              ];
@@ -49,7 +50,8 @@ rec {
     default        = [ "x86-64-v2"   ];
     x86-64         = [ ];
     x86-64-v2      = [ "x86-64"      ] ++ inferiors.x86-64;
-    westmere       = [ "x86-64-v2"   ] ++ inferiors.x86-64-v2;
+    nehalem        = [ "x86-64-v2"   ] ++ inferiors.x86-64-v2;
+    westmere       = [ "nehalem"     ] ++ inferiors.nehalem;
     sandybridge    = [ "westmere"    ] ++ inferiors.westmere;
     ivybridge      = [ "sandybridge" ] ++ inferiors.sandybridge;
     x86-64-v3      = [ "ivybridge"   ] ++ inferiors.ivybridge;
