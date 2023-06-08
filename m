From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/installer: Split `mkdir` mode into `chmod` command for clarity
Date: Thu, 08 Jun 2023 22:10:17 +0000
Message-ID: <236745.patch.e602b5ad6d55@nixpkgs.nixlore.dev>
In-Reply-To: <236745@nixpkgs.nixlore.dev>
References: <236745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236745/commits/e602b5ad6d5545b3693f7c897fb51763db95029a
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As recommended by ShellCheck
<https://github.com/koalaman/shellcheck/wiki/SC2174>.
---
 nixos/modules/installer/cd-dvd/channel.nix     | 6 ++++--
 nixos/modules/installer/tools/nixos-install.sh | 3 ++-
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/channel.nix b/nixos/modules/installer/cd-dvd/channel.nix
index 8426ba8fac00..eec0f0e9ead0 100644
--- a/nixos/modules/installer/cd-dvd/channel.nix
+++ b/nixos/modules/installer/cd-dvd/channel.nix
@@ -55,9 +55,11 @@ in
         ${config.nix.package.out}/bin/nix-env -p /nix/var/nix/profiles/per-user/root/channels \
           -i ${channelSources} --quiet --option build-use-substitutes false \
           ${optionalString config.boot.initrd.systemd.enable "--option sandbox false"} # There's an issue with pivot_root
-        mkdir -m 0700 -p /root/.nix-defexpr
+        mkdir -p /root/.nix-defexpr
+        chmod 0700 /root/.nix-defexpr
         ln -s /nix/var/nix/profiles/per-user/root/channels /root/.nix-defexpr/channels
-        mkdir -m 0755 -p /var/lib/nixos
+        mkdir -p /var/lib/nixos
+        chmod 0755 /var/lib/nixos
         touch /var/lib/nixos/did-channel-init
       fi
     '';
diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
index 20fec525e70b..1118cf2fdd4e 100755
--- a/nixos/modules/installer/tools/nixos-install.sh
+++ b/nixos/modules/installer/tools/nixos-install.sh
@@ -185,7 +185,8 @@ nix-env --store "$mountPoint" "${extraBuildFlags[@]}" \
         -p "$mountPoint"/nix/var/nix/profiles/system --set "$system" "${verbosity[@]}"
 
 # Mark the target as a NixOS installation, otherwise switch-to-configuration will chicken out.
-mkdir -m 0755 -p "$mountPoint/etc"
+mkdir -p "$mountPoint/etc"
+chmod 0755 "$mountPoint/etc"
 touch "$mountPoint/etc/NIXOS"
 
 # Switch to the new system configuration.  This will install Grub with
