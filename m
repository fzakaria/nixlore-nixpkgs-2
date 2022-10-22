From: "Jade Lovelace" <jadel@mercury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix: make nix.checkConfig == false entirely not check the config
Date: Sat, 22 Oct 2022 13:24:29 +0000
Message-ID: <197224.patch.c848da62c0e6@nixpkgs.nixlore.dev>
In-Reply-To: <197224@nixpkgs.nixlore.dev>
References: <197224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197224/commits/c848da62c0e6ac7ce35638eb387c4fe2d32d7e4b
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current implementation is a problem if you are developing plugins
that add configuration settings, which don't exist at the check phase.
---
 nixos/modules/services/misc/nix-daemon.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index ba3ea4c47ac1..88694e3daa31 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -63,7 +63,9 @@ let
         if pkgs.stdenv.hostPlatform != pkgs.stdenv.buildPlatform then ''
           echo "Ignoring validation for cross-compilation"
         ''
-        else ''
+        else if !cfg.checkConfig then ''
+          echo "Config checking disabled"
+        '' else ''
           echo "Validating generated nix.conf"
           ln -s $out ./nix.conf
           set -e
@@ -72,7 +74,7 @@ let
             ${cfg.package}/bin/nix show-config ${optionalString (isNixAtLeast "2.3pre") "--no-net"} \
               ${optionalString (isNixAtLeast "2.4pre") "--option experimental-features nix-command"} \
             |& sed -e 's/^warning:/error:/' \
-            | (! grep '${if cfg.checkConfig then "^error:" else "^error: unknown setting"}')
+            | (! grep '^error:')
           set -o pipefail
         '';
     };
