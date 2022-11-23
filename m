From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] lib/systems/architectures: add microarchitecture levels to inferiors
Date: Wed, 23 Nov 2022 14:03:08 +0000
Message-ID: <202526.patch.b47648471aea@nixpkgs.nixlore.dev>
In-Reply-To: <202526@nixpkgs.nixlore.dev>
References: <202526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202526/commits/b47648471aea03af6cfa013051cb7be9c9da5947
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/architectures.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/lib/systems/architectures.nix b/lib/systems/architectures.nix
index d1c510729620..ba3a571ed442 100644
--- a/lib/systems/architectures.nix
+++ b/lib/systems/architectures.nix
@@ -46,14 +46,18 @@ rec {
   # a superior CPU has all the features of an inferior and is able to build and test code for it
   inferiors = {
     # x86_64 Intel
-    default        = [ ];
-    westmere       = [ ];
+    default        = [ "x86-64-v2"   ];
+    x86-64         = [ ];
+    x86-64-v2      = [ "x86-64"      ] ++ inferiors.x86-64;
+    westmere       = [ "x86-64-v2"   ] ++ inferiors.x86-64-v2;
     sandybridge    = [ "westmere"    ] ++ inferiors.westmere;
     ivybridge      = [ "sandybridge" ] ++ inferiors.sandybridge;
-    haswell        = [ "ivybridge"   ] ++ inferiors.ivybridge;
+    x86-64-v3      = [ "ivybridge"   ] ++ inferiors.ivybridge;
+    haswell        = [ "x86-64-v3"   ] ++ inferiors.x86-64-v3;
     broadwell      = [ "haswell"     ] ++ inferiors.haswell;
     skylake        = [ "broadwell"   ] ++ inferiors.broadwell;
-    skylake-avx512 = [ "skylake"     ] ++ inferiors.skylake;
+    x86-64-v4      = [ "skylake"     ] ++ inferiors.skylake;
+    skylake-avx512 = [ "x86-64-v4"   ] ++ inferiors.x86-64-v4;
 
     # x86_64 AMD
     # TODO: fill this (need testing)
