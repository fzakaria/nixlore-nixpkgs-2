From: "Irgendeinwer" <irgendeinwer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] syncyomi: use excludedPackages, stdenv, src.tag, and fix darwin test
Date: Sun, 13 Dec 2026 14:44:01 +0000
Message-ID: <601881.patch.777a4b3109a1@nixpkgs.nixlore.dev>
In-Reply-To: <601881@nixpkgs.nixlore.dev>
References: <601881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601881/commits/777a4b3109a1fcbeda41f4d2892324ab1e7d4d9b
X-GitHub-Login: Irgendeinwer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syncyomi/package.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sy/syncyomi/package.nix b/pkgs/by-name/sy/syncyomi/package.nix
index 1f4f2cffde9d..cfe387607a53 100644
--- a/pkgs/by-name/sy/syncyomi/package.nix
+++ b/pkgs/by-name/sy/syncyomi/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   stdenvNoCC,
   fetchFromGitHub,
   iana-etc,
@@ -24,26 +25,32 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-fk7/fx4C2WC2QQtOxtEs6o7E9z1ADshY9fB8rwG2DR8=";
 
-  subPackages = [ "." ];
+  excludedPackages = [
+    "./e2e"
+    "./internal/backup/cmd/scrub"
+    "./tools/changes"
+  ];
 
   preConfigure = ''
     mkdir -p web/dist
     cp -r ${finalAttrs.passthru.web}/* web/dist
   '';
 
-  nativeCheckInputs = lib.optionals stdenvNoCC.hostPlatform.isDarwin [ libredirect.hook ];
+  nativeCheckInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libredirect.hook ];
 
-  preCheck = lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
+  preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
     export NIX_REDIRECTS=/etc/protocols=${iana-etc}/etc/protocols:/etc/services=${iana-etc}/etc/services
   '';
 
+  __darwinAllowLocalNetworking = true;
+
   ldflags = [
     "-s"
     "-w"
     "-X main.version=v${finalAttrs.version}"
   ];
 
-  postInstall = lib.optionalString (!stdenvNoCC.hostPlatform.isDarwin) ''
+  postInstall = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
     mv $out/bin/SyncYomi $out/bin/syncyomi
   '';
 
@@ -95,7 +102,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "Open-source project to synchronize Tachiyomi manga reading progress and library across multiple devices";
     homepage = "https://github.com/syncyomi/syncyomi";
-    changelog = "https://github.com/syncyomi/syncyomi/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/syncyomi/syncyomi/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [
       eriedaberrie
