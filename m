From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] lib/systems/platforms: set gcc.arch to x86-64-v2 equivalent on x86 platforms
Date: Wed, 23 Nov 2022 14:03:09 +0000
Message-ID: <202526.patch.baeda76307c3@nixpkgs.nixlore.dev>
In-Reply-To: <202526@nixpkgs.nixlore.dev>
References: <202526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202526/commits/baeda76307c348d3a89992d144d287be8b722f81
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/platforms.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
index d574943e47df..f762be869c89 100644
--- a/lib/systems/platforms.nix
+++ b/lib/systems/platforms.nix
@@ -16,6 +16,12 @@ rec {
       autoModules = true;
       target = "bzImage";
     };
+    gcc = {
+      # this should match the microarchitecture level of lib.systems.architectures.features.default
+      # but nehalem is used instead of x86-64-v2 because as of writting the bootstrapping gcc in stage 0 does not understand it
+      arch = "nehalem";
+      tune = "generic";
+    };
   };
 
   pc_simplekernel = lib.recursiveUpdate pc {
