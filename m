From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] lib/systems/architecture: bump default architecture to x86-64-v2
Date: Wed, 23 Nov 2022 14:03:07 +0000
Message-ID: <202526.patch.b810ffcb8542@nixpkgs.nixlore.dev>
In-Reply-To: <202526@nixpkgs.nixlore.dev>
References: <202526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202526/commits/b810ffcb8542f04ea371d2f2fa0d23fac9a9dbe6
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compile everything by default with SSE4.2 to gain free performance.
This also removes support for any CPU older than westmere.
---
 lib/systems/architectures.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/systems/architectures.nix b/lib/systems/architectures.nix
index 1103d32b3ea6..d1c510729620 100644
--- a/lib/systems/architectures.nix
+++ b/lib/systems/architectures.nix
@@ -2,8 +2,8 @@
 
 rec {
   # gcc.arch to its features (as in /proc/cpuinfo)
-  features = {
-    default        = [ ];
+  features = rec {
+    default        = x86-64-v2;
     # x86_64 Intel
     westmere       = [ "sse3" "ssse3" "sse4_1" "sse4_2"         "aes"                                    ];
     sandybridge    = [ "sse3" "ssse3" "sse4_1" "sse4_2"         "aes" "avx"                              ];
