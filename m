From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/modules/installer/cd-dvd/channel.nix: pin nixpkgs registry to pkgs.path via nix.settings.registry
Date: Wed, 31 Aug 2022 13:44:19 +0000
Message-ID: <189113.patch.31dbd4cb9196@nixpkgs.nixlore.dev>
In-Reply-To: <189113@nixpkgs.nixlore.dev>
References: <189113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189113/commits/31dbd4cb91968ac645f48c6804271b54d12cf37d
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/cd-dvd/channel.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/channel.nix b/nixos/modules/installer/cd-dvd/channel.nix
index 159a9ca28c3e..9893f5aa7dcb 100644
--- a/nixos/modules/installer/cd-dvd/channel.nix
+++ b/nixos/modules/installer/cd-dvd/channel.nix
@@ -31,6 +31,7 @@ let
 in
 
 {
+  nix.registry.nixpkgs.flake.outPath = pkgs.path;
   # Provide the NixOS/Nixpkgs sources in /etc/nixos.  This is required
   # for nixos-install.
   boot.postBootCommands = mkAfter
@@ -45,10 +46,6 @@ in
         ln -s /nix/var/nix/profiles/per-user/root/channels /root/.nix-defexpr/channels
         mkdir -m 0755 -p /var/lib/nixos
         touch /var/lib/nixos/did-channel-init
-        echo "pinning the nixpkgs registry entry to NixOS/Nixpkgs sources..."
-        ${config.nix.package.out}/bin/nix \
-          --extra-experimental-features 'nix-command flakes' \
-          registry pin nixpkgs ${toString pkgs.path}
       fi
     '';
 }
