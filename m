From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flake.nix: add armv6l/armv7l systems
Date: Mon, 06 Jul 2020 06:52:24 +0000
Message-ID: <92423.patch.4c26d0ec5f6c@nixpkgs.nixlore.dev>
In-Reply-To: <92423@nixpkgs.nixlore.dev>
References: <92423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92423/commits/4c26d0ec5f6ccc32ebf1b39b69d243d28bd4e9a0
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We built at least armv7l on hydra, therefor nixpkgs should also expose it.
---
 flake.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/flake.nix b/flake.nix
index e37621c6fc1c..d26cce1f8816 100644
--- a/flake.nix
+++ b/flake.nix
@@ -12,7 +12,14 @@
 
       lib = import ./lib;
 
-      systems = [ "x86_64-linux" "i686-linux" "x86_64-darwin" "aarch64-linux" ];
+      systems = [
+        "x86_64-linux"
+        "i686-linux"
+        "x86_64-darwin"
+        "aarch64-linux"
+        "armv6l-linux"
+        "armv7l-linux"
+      ];
 
       forAllSystems = f: lib.genAttrs systems (system: f system);
 
