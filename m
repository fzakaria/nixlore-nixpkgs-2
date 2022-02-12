From: "Moritz Hedtke" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/step-ca: Remove unnecessary passthru.tests
Date: Sat, 12 Feb 2022 23:50:00 +0000
Message-ID: <159692.patch.9d5aba4ac9fa@nixpkgs.nixlore.dev>
In-Reply-To: <159692@nixpkgs.nixlore.dev>
References: <159692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159692/commits/9d5aba4ac9facddfeefbcf809f124f2791294cee
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/step-ca.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
index 27b2ceed1a43..db7f81acd2a3 100644
--- a/nixos/modules/services/security/step-ca.nix
+++ b/nixos/modules/services/security/step-ca.nix
@@ -1,4 +1,4 @@
-{ config, lib, pkgs, nixosTests, ... }:
+{ config, lib, pkgs, ... }:
 let
   cfg = config.services.step-ca;
   settingsFormat = (pkgs.formats.json { });
@@ -82,8 +82,6 @@ in
       });
     in
     {
-      passthru.tests.step-ca = nixosTests.step-ca;
-
       assertions =
         [
           {
