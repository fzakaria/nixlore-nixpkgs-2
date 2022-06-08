From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/localtime: add missing mkRenamedOptionModule
Date: Wed, 08 Jun 2022 13:48:18 +0000
Message-ID: <176904.patch.c0b05f106f81@nixpkgs.nixlore.dev>
In-Reply-To: <176904@nixpkgs.nixlore.dev>
References: <176904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176904/commits/c0b05f106f816fd1dfe9a3ad71beb06f2d9bd1b5
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: ffae8569b01 ("nixos/localtimed: hopefully fix geoclue")
---
 nixos/modules/services/system/localtime.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/system/localtime.nix b/nixos/modules/services/system/localtime.nix
index 6383e454e76b..689453375f5a 100644
--- a/nixos/modules/services/system/localtime.nix
+++ b/nixos/modules/services/system/localtime.nix
@@ -5,6 +5,8 @@ with lib;
 let
   cfg = config.services.localtimed;
 in {
+  imports = [ (lib.mkRenamedOptionModule [ "services" "localtime" ] [ "services" "localtimed" ]) ];
+
   options = {
     services.localtimed = {
       enable = mkOption {
