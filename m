From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos: Warn at most once in assertions.nix
Date: Thu, 22 Dec 2022 00:56:24 +0000
Message-ID: <207187.patch.82bc82d67d17@nixpkgs.nixlore.dev>
In-Reply-To: <207187@nixpkgs.nixlore.dev>
References: <207187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207187/commits/82bc82d67d1773ad999f818e4272c2cc7ee5becf
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/assertions.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/misc/assertions.nix b/nixos/modules/misc/assertions.nix
index 93ed416d40bc..dc891588cd80 100644
--- a/nixos/modules/misc/assertions.nix
+++ b/nixos/modules/misc/assertions.nix
@@ -44,11 +44,20 @@
       '';
     };
 
+    assertionsAndWarnings = lib.mkOption {
+      description = ''
+        A value that when evaluated, performs the assertions and warnings checks.
+        This option always has value `null`, but its evaluation triggers the side effects.
+      '';
+    };
+
   };
 
   config = {
 
-    assertAndWarn = val: lib.asserts.checkAssertWarn config.assertions config.warnings val;
+    assertAndWarn = val: builtins.seq config.assertionsAndWarnings val;
+
+    assertionsAndWarnings = lib.asserts.checkAssertWarn config.assertions config.warnings null;
 
   };
 
