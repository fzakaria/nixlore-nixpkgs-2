From: "Sander van der Burg" <svanderburg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/disnix: configure the remote client by default, if multi-user mode has been enabled
Date: Thu, 06 May 2021 19:35:09 +0000
Message-ID: <121949.patch.6fdbcf939f64@nixpkgs.nixlore.dev>
In-Reply-To: <121949@nixpkgs.nixlore.dev>
References: <121949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121949/commits/6fdbcf939f64af95408ee5bae8f89e7d5617e57c
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 77295e7e6b366d593dc25cdbf3b1b44ccd6e2007)
---
 nixos/modules/services/misc/disnix.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/disnix.nix b/nixos/modules/services/misc/disnix.nix
index 41483d80a2dd..b30ac9840dda 100644
--- a/nixos/modules/services/misc/disnix.nix
+++ b/nixos/modules/services/misc/disnix.nix
@@ -53,6 +53,7 @@ in
 
     environment.systemPackages = [ pkgs.disnix ] ++ optional cfg.useWebServiceInterface pkgs.DisnixWebService;
     environment.variables.PATH = lib.optionals cfg.enableProfilePath (map (profileName: "/nix/var/nix/profiles/disnix/${profileName}/bin" ) cfg.profiles);
+    environment.variables.DISNIX_REMOTE_CLIENT = lib.optionalString (cfg.enableMultiUser) "disnix-client";
 
     services.dbus.enable = true;
     services.dbus.packages = [ pkgs.disnix ];
