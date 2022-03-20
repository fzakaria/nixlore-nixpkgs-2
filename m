From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/20] nixos/lib/systemd-lib.nix: move comment back down to packages
Date: Sun, 20 Mar 2022 08:04:15 +0000
Message-ID: <164943.patch.fc91cdb5bcd9@nixpkgs.nixlore.dev>
In-Reply-To: <164943@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943/commits/fc91cdb5bcd909f32496c4b69347fb1bd0755a77
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/164943#discussion_r833215903
---
 nixos/lib/systemd-lib.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
index aba63886e0f5..918180a014b2 100644
--- a/nixos/lib/systemd-lib.nix
+++ b/nixos/lib/systemd-lib.nix
@@ -293,7 +293,7 @@ in rec {
 
   mkServiceConfig = path: { name, config, ... }: {
     config = mkMerge
-      [ { # Default path for systemd services.  Should be quite minimal.
+      [ {
           path = mkAfter path;
           environment.PATH = mkIf (config.path != []) "${makeBinPath config.path}:${makeSearchPathOutput "bin" "sbin" config.path}";
         }
@@ -324,6 +324,7 @@ in rec {
       ];
   };
 
+  # Default path for systemd services. Should be quite minimal.
   serviceConfig = mkServiceConfig [
     pkgs.coreutils
     pkgs.findutils
