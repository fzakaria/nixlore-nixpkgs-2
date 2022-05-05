From: "Claudio Bley" <claudio.bley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] illum: Restart service on failure
Date: Thu, 05 May 2022 20:37:09 +0000
Message-ID: <171709.patch.fd3d1a834bb1@nixpkgs.nixlore.dev>
In-Reply-To: <171709@nixpkgs.nixlore.dev>
References: <171709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171709/commits/fd3d1a834bb17fc76c89175e8aa690bbf21f8b04
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If there is a fatal error and illum exits, it should be safe to restart it.
---
 nixos/modules/services/hardware/illum.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/hardware/illum.nix b/nixos/modules/services/hardware/illum.nix
index ff73c99a6537..7f7a85000234 100644
--- a/nixos/modules/services/hardware/illum.nix
+++ b/nixos/modules/services/hardware/illum.nix
@@ -28,6 +28,7 @@ in {
       description = "Backlight Adjustment Service";
       wantedBy = [ "multi-user.target" ];
       serviceConfig.ExecStart = "${pkgs.illum}/bin/illum-d";
+      serviceConfig.Restart = "on-failure";
     };
 
   };
