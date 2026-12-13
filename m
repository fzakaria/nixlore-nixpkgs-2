From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] chicken: enable strictDeps
Date: Sun, 13 Dec 2026 20:29:21 +0000
Message-ID: <602004.patch.6e22af0b95ad@nixpkgs.nixlore.dev>
In-Reply-To: <602004@nixpkgs.nixlore.dev>
References: <602004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602004/commits/6e22af0b95adb04ce58939073aa799c84fbedecf
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/chicken/common/chicken.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/compilers/chicken/common/chicken.nix b/pkgs/development/compilers/chicken/common/chicken.nix
index 9b043ef00a38..c8abbb4bb96f 100644
--- a/pkgs/development/compilers/chicken/common/chicken.nix
+++ b/pkgs/development/compilers/chicken/common/chicken.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bashNonInteractive,
   fetchurl,
   makeWrapper,
   darwin,
@@ -261,6 +262,10 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals isCrossChicken [ buildChicken ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.autoSignDarwinBinariesHook ];
 
+  buildInputs = [
+    bashNonInteractive # Shebang of bin/feathers
+  ];
+
   # The libraries to link programs for the target with depend on the target's
   # PLATFORM, so they are taken from the runtime built with it rather than
   # from the cross chicken's own, as the manual does for Windows.
@@ -292,6 +297,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
   __structuredAttrs = true;
+  strictDeps = true;
   enableParallelBuilding = true;
   # On platforms that need relinking, the install-bin target deletes
   # libchicken.so and relinks it, racing with install-libs, which installs it.
