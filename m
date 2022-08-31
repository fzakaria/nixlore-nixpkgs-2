From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/modules/installer/cd-dvd/channel.nix: pin nixpkgs registry to pkgs.path via boot.postBootCommands
Date: Wed, 31 Aug 2022 13:44:18 +0000
Message-ID: <189113.patch.2367007613f5@nixpkgs.nixlore.dev>
In-Reply-To: <189113@nixpkgs.nixlore.dev>
References: <189113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189113/commits/2367007613f53172caedd0e958506b7f2fc3a36d
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/cd-dvd/channel.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/installer/cd-dvd/channel.nix b/nixos/modules/installer/cd-dvd/channel.nix
index 2f91cd39881d..159a9ca28c3e 100644
--- a/nixos/modules/installer/cd-dvd/channel.nix
+++ b/nixos/modules/installer/cd-dvd/channel.nix
@@ -45,6 +45,10 @@ in
         ln -s /nix/var/nix/profiles/per-user/root/channels /root/.nix-defexpr/channels
         mkdir -m 0755 -p /var/lib/nixos
         touch /var/lib/nixos/did-channel-init
+        echo "pinning the nixpkgs registry entry to NixOS/Nixpkgs sources..."
+        ${config.nix.package.out}/bin/nix \
+          --extra-experimental-features 'nix-command flakes' \
+          registry pin nixpkgs ${toString pkgs.path}
       fi
     '';
 }
