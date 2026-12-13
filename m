From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] git-pages: add `passthru.tests.systemd-security`
Date: Sun, 13 Dec 2026 16:48:00 +0000
Message-ID: <601927.patch.e138ad829928@nixpkgs.nixlore.dev>
In-Reply-To: <601927@nixpkgs.nixlore.dev>
References: <601927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601927/commits/e138ad82992878b137eafac1084b902a968b9ce7
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-fable-5-2
---
 pkgs/by-name/gi/git-pages/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gi/git-pages/package.nix b/pkgs/by-name/gi/git-pages/package.nix
index f22bd79a58b4..cfbd9142180f 100644
--- a/pkgs/by-name/gi/git-pages/package.nix
+++ b/pkgs/by-name/gi/git-pages/package.nix
@@ -8,6 +8,7 @@
   formats,
   coreutils,
   nixosTests,
+  testers,
 }:
 
 buildGoModule (finalAttrs: {
@@ -38,6 +39,10 @@ buildGoModule (finalAttrs: {
   passthru = {
     tests = lib.optionalAttrs (!stdenv.hostPlatform.isDarwin) {
       inherit (nixosTests) git-pages-modular;
+      systemd-security = testers.systemdSecurity {
+        unit = nixosTests.git-pages-modular.nodes.machine.systemd.units."git-pages.service".unit;
+        maxExposure = 3.2;
+      };
     };
     updateScript = nix-update-script { };
     services.default = {
