From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lib/systems/architectures: add microarchitecture levels to inferiors
Date: Fri, 30 Dec 2022 19:16:11 +0000
Message-ID: <208398.patch.60341d64f404@nixpkgs.nixlore.dev>
In-Reply-To: <208398@nixpkgs.nixlore.dev>
References: <208398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208398/commits/60341d64f404c25a61a93dacedabeb26451c8a53
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/architectures.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/lib/systems/architectures.nix b/lib/systems/architectures.nix
index ad5794af6749..2e076568ed82 100644
--- a/lib/systems/architectures.nix
+++ b/lib/systems/architectures.nix
@@ -47,14 +47,18 @@ rec {
   inferiors = {
     # x86_64 Intel
     # https://gcc.gnu.org/onlinedocs/gcc/x86-Options.html
-    default        = [ ];
-    westmere       = [ ];
+    default        = [ "x86-64-v2"      ];
+    x86-64         = [ ];
+    x86-64-v2      = [ "x86-64"         ] ++ inferiors.x86-64;
+    westmere       = [ "x86-64-v2"      ] ++ inferiors.x86-64-v2;
     sandybridge    = [ "westmere"       ] ++ inferiors.westmere;
     ivybridge      = [ "sandybridge"    ] ++ inferiors.sandybridge;
-    haswell        = [ "ivybridge"      ] ++ inferiors.ivybridge;
+    x86-64-v3      = [ "ivybridge"      ] ++ inferiors.ivybridge;
+    haswell        = [ "x86-64-v3"      ] ++ inferiors.x86-64-v3;
     broadwell      = [ "haswell"        ] ++ inferiors.haswell;
     skylake        = [ "broadwell"      ] ++ inferiors.broadwell;
-    skylake-avx512 = [ "skylake"        ] ++ inferiors.skylake;
+    x86-64-v4      = [ "skylake"        ] ++ inferiors.skylake;
+    skylake-avx512 = [ "x86-64-v4"      ] ++ inferiors.x86-64-v4;
     cannonlake     = [ "skylake-avx512" ] ++ inferiors.skylake-avx512;
     icelake-client = [ "cannonlake"     ] ++ inferiors.cannonlake;
     icelake-server = [ "icelake-client" ] ++ inferiors.icelake-client;
