From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] ktls-utils: add `passthru.tests.systemd-security`
Date: Sun, 13 Dec 2026 16:48:01 +0000
Message-ID: <601927.patch.94b87475d528@nixpkgs.nixlore.dev>
In-Reply-To: <601927@nixpkgs.nixlore.dev>
References: <601927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601927/commits/94b87475d52808d50d5df8bd1ad30df56a69e7c9
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-fable-5-2
---
 pkgs/by-name/kt/ktls-utils/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/kt/ktls-utils/package.nix b/pkgs/by-name/kt/ktls-utils/package.nix
index 285b596d6245..94213354433e 100644
--- a/pkgs/by-name/kt/ktls-utils/package.nix
+++ b/pkgs/by-name/kt/ktls-utils/package.nix
@@ -12,6 +12,7 @@
   withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
   nix-update-script,
   nixosTests,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -51,6 +52,10 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     updateScript = nix-update-script { };
     tests.nixos = nixosTests.tlshd;
+    tests.systemd-security = testers.systemdSecurity {
+      unit = nixosTests.tlshd.nodes.server.systemd.units."tlshd.service".unit;
+      maxExposure = 6.2;
+    };
     services.default = {
       imports = [ (lib.modules.importApply ./service.nix { }) ];
       tlshd.package = finalAttrs.finalPackage;
