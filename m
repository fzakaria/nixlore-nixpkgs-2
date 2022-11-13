From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 71/78] flutter.buildFlutterApplication: Supply package metadata to overrides
Date: Sun, 13 Nov 2022 13:26:29 +0000
Message-ID: <201027.patch.37e93f7c3b9c@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027/commits/37e93f7c3b9c98eef13733f2a558194db2d1b0f6
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/flutter/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/flutter/default.nix b/pkgs/build-support/flutter/default.nix
index 8c732c337794..70428736c324 100644
--- a/pkgs/build-support/flutter/default.nix
+++ b/pkgs/build-support/flutter/default.nix
@@ -115,7 +115,16 @@ in
 builtins.foldl'
   (prev: package:
   if packageOverrideRepository ? ${package.name}
-  then prev.overrideAttrs packageOverrideRepository.${package.name}
+  then
+    prev.overrideAttrs
+      (packageOverrideRepository.${package.name} {
+        inherit (package)
+          name
+          version
+          kind
+          source
+          dependencies;
+      })
   else prev)
   baseDerivation
   productPackages
