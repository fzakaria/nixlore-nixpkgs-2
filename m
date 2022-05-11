From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mold: wrap with ld-wrapper
Date: Wed, 11 May 2022 05:57:50 +0000
Message-ID: <172452.patch.e00094a06e68@nixpkgs.nixlore.dev>
In-Reply-To: <172452@nixpkgs.nixlore.dev>
References: <172452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172452/commits/e00094a06e68cbfa453355784d4eccbb66445f91
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/mold/default.nix | 30 +++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/pkgs/development/tools/mold/default.nix b/pkgs/development/tools/mold/default.nix
index 514835e81e4c..3a5659221ca7 100644
--- a/pkgs/development/tools/mold/default.nix
+++ b/pkgs/development/tools/mold/default.nix
@@ -1,6 +1,7 @@
 { stdenv
 , fetchFromGitHub
 , lib
+, coreutils
 , autoPatchelfHook
 , cmake
 , llvmPackages_latest
@@ -30,6 +31,35 @@ stdenv.mkDerivation rec {
   LTO = 1;
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
+  suffixSalt = lib.replaceStrings ["-" "."] ["_" "_"] stdenv.targetPlatform.config;
+  wrapperName = "MOLD_WRAPPER";
+  coreutils_bin = lib.getBin coreutils;
+  postInstall = let
+    targetPrefix = lib.optionalString (stdenv.targetPlatform != stdenv.hostPlatform)
+                                          (stdenv.targetPlatform.config + "-");
+  in ''
+    mkdir -p $out/nix-support
+
+    mv $out/bin/mold $out/bin/.mold
+
+    export prog=$out/bin/.mold
+    substituteAll \
+      ${../../../build-support/bintools-wrapper/ld-wrapper.sh} \
+      "$out/bin/${targetPrefix}mold"
+    chmod +x "$out/bin/${targetPrefix}mold"
+    ln -s $out/bin/${targetPrefix}mold $out/bin/${targetPrefix}ld
+
+    substituteAll \
+      ${../../../build-support/bintools-wrapper/add-flags.sh} \
+      $out/nix-support/add-flags.sh
+    substituteAll \
+      ${../../../build-support/bintools-wrapper/add-hardening.sh} \
+      $out/nix-support/add-hardening.sh
+    substituteAll \
+      ${../../../build-support/wrapper-common/utils.bash} \
+      $out/nix-support/utils.bash
+  '';
+
   passthru = {
     updateScript = nix-update-script {
       attrPath = pname;
