From: "Ivan Sosnov" <ivanmsosnov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adguardhome: 1.0.0 -> 1.0.2
Date: Sun, 13 Dec 2026 17:52:55 +0000
Message-ID: <601948.patch.2229b2110493@nixpkgs.nixlore.dev>
In-Reply-To: <601948@nixpkgs.nixlore.dev>
References: <601948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601948/commits/2229b21104933d608ed9f0d10a96cf8d958e7b30
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2cb8f6fac67df4d575983680abd97a26aa507715)
---
 pkgs/by-name/ad/adguardhome/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ad/adguardhome/package.nix b/pkgs/by-name/ad/adguardhome/package.nix
index 5ef5d9c6b9a3..57cecb700159 100644
--- a/pkgs/by-name/ad/adguardhome/package.nix
+++ b/pkgs/by-name/ad/adguardhome/package.nix
@@ -10,15 +10,15 @@
 
 buildGoModule (finalAttrs: {
   pname = "adguardhome";
-  version = "1.0.0";
+  version = "1.0.2";
   src = fetchFromGitHub {
     owner = "AdguardTeam";
     repo = "AdGuardHome";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+pn+0OEk9CR3HdMvxtpAUId2ivzZWTHVuDO6gfCGGOw=";
+    hash = "sha256-IM+deFWD0cVLJr8koiKY0lMaVLLaSRoahCLuwDiqJ+0=";
   };
 
-  vendorHash = "sha256-J9MjRREeFe3NI9jmECaZ6rqRIRwDx2PfcgirJOPx084=";
+  vendorHash = "sha256-gGU1FQtC/nfOY49xvRKLw0pR/Wm4J5E4+syCjqITLgE=";
 
   dashboard = buildNpmPackage {
     inherit (finalAttrs) src version;
@@ -26,7 +26,7 @@ buildGoModule (finalAttrs: {
     postPatch = ''
       cd client_v2
     '';
-    npmDepsHash = "sha256-PV5G1DOOk1Q2dJNfBp9uEeRIFHyUBpf8Un9X8AX9Ro8=";
+    npmDepsHash = "sha256-3RV0lfhXBRSY6NkRMFdXa9On0UT3+NXYbiQs520ny4U=";
     npmBuildScript = "build-prod";
     postBuild = ''
       mkdir -p $out/build/
@@ -59,7 +59,7 @@ buildGoModule (finalAttrs: {
 
   passthru = {
     updateScript = ./update.sh;
-    schema_version = 34;
+    schema_version = 35;
     tests.adguardhome = nixosTests.adguardhome;
     tests.version = testers.testVersion {
       package = finalAttrs.finalPackage;
