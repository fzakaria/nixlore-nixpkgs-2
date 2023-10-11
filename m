From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prosody: modernize config suggestions from prosodyctl check
Date: Wed, 11 Oct 2023 18:59:15 +0000
Message-ID: <260507.patch.1aeac1e26faf@nixpkgs.nixlore.dev>
In-Reply-To: <260507@nixpkgs.nixlore.dev>
References: <260507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260507/commits/1aeac1e26faf212f4b3de17bc76fc0b60a5d9513
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

'use_libevent' -- instead, use 'network_backend = "event"'
---
 nixos/modules/services/networking/prosody.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
index 0066c77438f4..5f6a8be4f5c5 100644
--- a/nixos/modules/services/networking/prosody.nix
+++ b/nixos/modules/services/networking/prosody.nix
@@ -780,10 +780,9 @@ in
       admins = ${toLua cfg.admins}
 
       -- we already build with libevent, so we can just enable it for a more performant server
-      use_libevent = true
+      network_backend = "event"
 
       modules_enabled = {
-
         ${ lib.concatStringsSep "\n  " (lib.mapAttrsToList
           (name: val: optionalString val "${toLua name};")
         cfg.modules) }
