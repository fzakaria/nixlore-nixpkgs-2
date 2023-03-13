From: "Dennis Gosnell" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/82] nix-output-monitor: use hermes-json-0.2.0.1
Date: Mon, 13 Mar 2023 10:47:48 +0000
Message-ID: <220972.patch.3009eda91b99@nixpkgs.nixlore.dev>
In-Reply-To: <220972@nixpkgs.nixlore.dev>
References: <220972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220972/commits/3009eda91b99771947fb4c983455c89ee58270ff
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/nix/nix-output-monitor/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/nix/nix-output-monitor/default.nix b/pkgs/tools/nix/nix-output-monitor/default.nix
index 9b3b0eebd91a..49cc4d2bedcc 100644
--- a/pkgs/tools/nix/nix-output-monitor/default.nix
+++ b/pkgs/tools/nix/nix-output-monitor/default.nix
@@ -3,6 +3,7 @@
   expect,
   haskellPackages,
   installShellFiles,
+  lib
 }: let
   inherit (haskell.lib.compose) justStaticExecutables overrideCabal;
   overrides = {
@@ -17,7 +18,14 @@
     '';
     mainProgram = "nom";
   };
+  nom-pkg = haskellPackages.callPackage ./generated-package.nix { };
+  nom-pkg-with-scope = nom-pkg.overrideScope (hfinal: hprev: {
+    hermes-json = hfinal.hermes-json_0_2_0_1;
+  });
 in
-  justStaticExecutables
-  (overrideCabal overrides
-    (haskellPackages.callPackage ./generated-package.nix {}))
+lib.pipe
+  nom-pkg-with-scope
+  [
+    (overrideCabal overrides)
+    justStaticExecutables
+  ]
