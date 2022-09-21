From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] LD_PRELOAD mimalloc in musl native stdenv
Date: Wed, 21 Sep 2022 18:58:22 +0000
Message-ID: <192281.patch.4357994a6afc@nixpkgs.nixlore.dev>
In-Reply-To: <192281@nixpkgs.nixlore.dev>
References: <192281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192281/commits/4357994a6afcb79a437193f282e2076576a27133
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh  | 5 +++++
 pkgs/stdenv/linux/default.nix | 7 +++++--
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index cbf2a2ceb8de..78fbae6c8a88 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -1273,6 +1273,9 @@ buildPhase() {
 
 
 checkPhase() {
+    LD_PRELOAD_OLD="$LD_PRELOAD"
+    unset LD_PRELOAD
+
     runHook preCheck
 
     if [[ -z "${foundMakefile:-}" ]]; then
@@ -1316,6 +1319,8 @@ checkPhase() {
     fi
 
     runHook postCheck
+
+    LD_PRELOAD="$LD_PRELOAD_OLD"
 }
 
 
diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index 878190738286..1dc8dbfd68b7 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -488,7 +488,9 @@ in
       targetPlatform = localSystem;
       inherit config;
 
-      preHook = commonPreHook;
+      preHook = commonPreHook + lib.optionalString (localSystem.libc == "musl") ''
+        export LD_PRELOAD="${prevStage.mimalloc-minimal}/lib/libmimalloc.so"
+      '';
 
       initialPath =
         ((import ../generic/common-path.nix) {pkgs = prevStage;});
@@ -529,7 +531,8 @@ in
             binutils gcc gcc.cc gcc.cc.lib gcc.expand-response-params
           ]
           ++ lib.optionals (!localSystem.isx86 || localSystem.libc == "musl")
-            [ prevStage.updateAutotoolsGnuConfigScriptsHook prevStage.gnu-config ];
+            [ prevStage.updateAutotoolsGnuConfigScriptsHook prevStage.gnu-config ]
+        ++ lib.optional (localSystem.libc == "musl") [ prevStage.mimalloc-minimal ];
 
       overrides = self: super: {
         inherit (prevStage)
