From: "Mathijs Kwik" <mathijs@bluescreen303.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/networking: remove duplicate ::1 line in /etc/hosts this fixes ssh with kerberos
Date: Sun, 04 Jul 2021 20:14:01 +0000
Message-ID: <129270.patch.2978af5a8326@nixpkgs.nixlore.dev>
In-Reply-To: <129270@nixpkgs.nixlore.dev>
References: <129270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129270/commits/2978af5a8326f1db23101b69d7a0dd4ae91d9ca0
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/networking.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
index 8c4eec510e5d..b78eb19ea62f 100644
--- a/nixos/modules/config/networking.nix
+++ b/nixos/modules/config/networking.nix
@@ -162,7 +162,7 @@ in
     in {
       "127.0.0.2" = hostnames;
     } // optionalAttrs cfg.enableIPv6 {
-      "::1" = hostnames;
+      "::1" = hostnames ++ [ "localhost" ];
     };
 
     networking.hostFiles = let
@@ -172,7 +172,6 @@ in
       # FQDN so that e.g. "hostname -f" works correctly.
       localhostHosts = pkgs.writeText "localhost-hosts" ''
         127.0.0.1 localhost
-        ${optionalString cfg.enableIPv6 "::1 localhost"}
       '';
       stringHosts =
         let
