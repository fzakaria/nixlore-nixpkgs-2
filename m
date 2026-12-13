From: "Irgendeinwer" <irgendeinwer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] syncyomi: fix updateScript and set subPackages
Date: Sun, 13 Dec 2026 14:43:57 +0000
Message-ID: <601881.patch.4568e52b64b1@nixpkgs.nixlore.dev>
In-Reply-To: <601881@nixpkgs.nixlore.dev>
References: <601881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601881/commits/4568e52b64b197f904b3a550cd0967b9762e5a00
X-GitHub-Login: Irgendeinwer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213144357.QrXQprZ2x5bSqapJUp_YUM1aJ76GHXjoOa6zRozVMeo@z>

---
 pkgs/by-name/sy/syncyomi/package.nix | 88 ++++++++++++++++------------
 1 file changed, 49 insertions(+), 39 deletions(-)

diff --git a/pkgs/by-name/sy/syncyomi/package.nix b/pkgs/by-name/sy/syncyomi/package.nix
index efa5fe51b9cc..90d3c9d92612 100644
--- a/pkgs/by-name/sy/syncyomi/package.nix
+++ b/pkgs/by-name/sy/syncyomi/package.nix
@@ -39,46 +39,11 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-7AySGQBQHaTp2M1uj5581ZqcpzgexI1KvanWMOc6rx0=";
 
-  web = stdenvNoCC.mkDerivation (webFinalAttrs: {
-    pname = "${finalAttrs.pname}-web";
-    inherit (finalAttrs) src version;
-    sourceRoot = "${webFinalAttrs.src.name}/web";
-
-    pnpmDeps = fetchPnpmDeps {
-      inherit (webFinalAttrs)
-        pname
-        version
-        src
-        sourceRoot
-        ;
-      pnpm = pnpm_10;
-      fetcherVersion = 4;
-      hash = "sha256-i4ji/NjK6/hpqrma+DJ2x5kKq/YEN3Cy8mKQLy1M+dU=";
-    };
-
-    nativeBuildInputs = [
-      nodejs
-      pnpmConfigHook
-      pnpm_10
-    ];
-
-    env.ESBUILD_BINARY_PATH = lib.getExe lockedEsbuild;
-
-    buildPhase = ''
-      runHook preBuild
-      pnpm build
-      runHook postBuild
-    '';
-
-    installPhase = ''
-      runHook preInstall
-      cp -r dist $out
-      runHook postInstall
-    '';
-  });
+  subPackages = [ "." ];
 
   preConfigure = ''
-    cp -r $web/* web/dist
+    mkdir -p web/dist
+    cp -r ${finalAttrs.passthru.web}/* web/dist
   '';
 
   nativeCheckInputs = lib.optionals stdenvNoCC.hostPlatform.isDarwin [ libredirect.hook ];
@@ -97,7 +62,52 @@ buildGoModule (finalAttrs: {
     mv $out/bin/SyncYomi $out/bin/syncyomi
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    web = stdenvNoCC.mkDerivation (webFinalAttrs: {
+      pname = "${finalAttrs.pname}-web";
+      inherit (finalAttrs) src version;
+      sourceRoot = "${webFinalAttrs.src.name}/web";
+
+      pnpmDeps = fetchPnpmDeps {
+        inherit (webFinalAttrs)
+          pname
+          version
+          src
+          sourceRoot
+          ;
+        pnpm = pnpm_10;
+        fetcherVersion = 4;
+        hash = "sha256-i4ji/NjK6/hpqrma+DJ2x5kKq/YEN3Cy8mKQLy1M+dU=";
+      };
+
+      nativeBuildInputs = [
+        nodejs
+        pnpmConfigHook
+        pnpm_10
+      ];
+
+      env.ESBUILD_BINARY_PATH = lib.getExe lockedEsbuild;
+
+      buildPhase = ''
+        runHook preBuild
+        pnpm build
+        runHook postBuild
+      '';
+
+      installPhase = ''
+        runHook preInstall
+        cp -r dist $out
+        runHook postInstall
+      '';
+    });
+
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "web"
+      ];
+    };
+  };
 
   meta = {
     description = "Open-source project to synchronize Tachiyomi manga reading progress and library across multiple devices";
