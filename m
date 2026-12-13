From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] ghostunnel: add `passthru.tests.systemd-security`
Date: Sun, 13 Dec 2026 16:47:59 +0000
Message-ID: <601927.patch.aab97e89ac78@nixpkgs.nixlore.dev>
In-Reply-To: <601927@nixpkgs.nixlore.dev>
References: <601927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601927/commits/aab97e89ac781aa4945f7f1c08ef57fc6fcc5723
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-fable-5-2
---
 pkgs/by-name/gh/ghostunnel/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/gh/ghostunnel/package.nix b/pkgs/by-name/gh/ghostunnel/package.nix
index 4ba21d359ce3..89b6d2e4afaf 100644
--- a/pkgs/by-name/gh/ghostunnel/package.nix
+++ b/pkgs/by-name/gh/ghostunnel/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   lib,
   nixosTests,
+  testers,
 }:
 
 buildGo127Module (finalAttrs: {
@@ -34,6 +35,11 @@ buildGo127Module (finalAttrs: {
   passthru.tests = {
     nixos = nixosTests.ghostunnel;
     podman = nixosTests.podman-tls-ghostunnel;
+    systemd-security = testers.systemdSecurity {
+      unit =
+        nixosTests.ghostunnel-modular.nodes.service.systemd.units."ghostunnel-plain-old.service".unit;
+      maxExposure = 8.3;
+    };
   };
 
   passthru.services.default = {
