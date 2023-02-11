From: "Rafal Proszowski" <paroxp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/prowlarr: mount bind custom directory
Date: Sat, 11 Feb 2023 12:27:12 +0000
Message-ID: <215817.patch.fed4f2534b56@nixpkgs.nixlore.dev>
In-Reply-To: <215817@nixpkgs.nixlore.dev>
References: <215817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215817/commits/fed4f2534b56dc00f882de2fd1a72fb60b863ba8
X-GitHub-Login: paroxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addressing some reservations to preserve supportability for
`DynamicUser`.
---
 nixos/modules/services/misc/prowlarr.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/prowlarr.nix b/nixos/modules/services/misc/prowlarr.nix
index 15e5477cc36d..f6339b2df4fe 100644
--- a/nixos/modules/services/misc/prowlarr.nix
+++ b/nixos/modules/services/misc/prowlarr.nix
@@ -4,7 +4,6 @@ with lib;
 
 let
   cfg = config.services.prowlarr;
-
 in
 {
   options = {
@@ -13,7 +12,7 @@ in
 
       dataDir = mkOption {
         type = types.str;
-        default = "/var/lib/prowlarr/.config/Prowlarr";
+        default = "/var/lib/private/prowlarr";
         description = lib.mdDoc "The directory where Prowlarr stores its data files.";
       };
 
@@ -44,7 +43,8 @@ in
         Type = "simple";
         DynamicUser = true;
         StateDirectory = "prowlarr";
-        ExecStart = "${cfg.package}/bin/Prowlarr -nobrowser -data=${cfg.dataDir}";
+        BindPaths = [ cfg.dataDir ];
+        ExecStart = "${cfg.package}/bin/Prowlarr -nobrowser -data=/var/lib/prowlarr";
         Restart = "on-failure";
       };
     };
