From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] snid: add `passthru.tests.systemd-security`
Date: Sun, 13 Dec 2026 16:48:02 +0000
Message-ID: <601927.patch.ac8e9b60bca8@nixpkgs.nixlore.dev>
In-Reply-To: <601927@nixpkgs.nixlore.dev>
References: <601927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601927/commits/ac8e9b60bca8a2c2d12444bc06f9f274607d8d0f
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-fable-5-2
---
 pkgs/by-name/sn/snid/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/sn/snid/package.nix b/pkgs/by-name/sn/snid/package.nix
index 7b9880ce873b..5b2e469af270 100644
--- a/pkgs/by-name/sn/snid/package.nix
+++ b/pkgs/by-name/sn/snid/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   nixosTests,
+  testers,
 }:
 
 buildGoModule (finalAttrs: {
@@ -20,6 +21,10 @@ buildGoModule (finalAttrs: {
 
   passthru = {
     tests.nixos = nixosTests.snid;
+    tests.systemd-security = testers.systemdSecurity {
+      unit = nixosTests.snid.nodes.machine.systemd.units."snid.service".unit;
+      maxExposure = 8.3;
+    };
     services.default = {
       imports = [ (lib.modules.importApply ./service.nix { }) ];
       snid.package = finalAttrs.finalPackage;
