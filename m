From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] easytier: add `passthru.tests.systemd-security`
Date: Sun, 13 Dec 2026 16:47:58 +0000
Message-ID: <601927.patch.a85ed3a6207b@nixpkgs.nixlore.dev>
In-Reply-To: <601927@nixpkgs.nixlore.dev>
References: <601927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601927/commits/a85ed3a6207b419a4fc546b9f352b17477d3461a
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-fable-5-2
---
 pkgs/by-name/ea/easytier/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ea/easytier/package.nix b/pkgs/by-name/ea/easytier/package.nix
index 723edb6a9638..7f8a1592cbf9 100644
--- a/pkgs/by-name/ea/easytier/package.nix
+++ b/pkgs/by-name/ea/easytier/package.nix
@@ -9,6 +9,7 @@
   zstd,
   sqlite,
   nixosTests,
+  testers,
   nix-update-script,
   installShellFiles,
   mold,
@@ -67,7 +68,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doCheck = false; # tests failed due to heavy rely on network
 
   passthru = {
-    tests = { inherit (nixosTests) easytier easytier-modular; };
+    tests = {
+      inherit (nixosTests) easytier easytier-modular;
+      systemd-security = testers.systemdSecurity {
+        unit = nixosTests.easytier-modular.nodes.relay.systemd.units."easytier-default.service".unit;
+        maxExposure = 5.3;
+      };
+    };
     updateScript = nix-update-script { };
   };
 
