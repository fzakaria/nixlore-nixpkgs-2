From: "Chad" <chad@catlett.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/libvirtd: ignore existing config files
Date: Mon, 05 Jun 2023 21:52:46 +0000
Message-ID: <236162.patch.85ae1ee155cb@nixpkgs.nixlore.dev>
In-Reply-To: <236162@nixpkgs.nixlore.dev>
References: <236162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236162/commits/85ae1ee155cb73acb52ca457a05e207c3aaf04cb
X-GitHub-Login: chadcatlett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because the script gets written out with errexit enabled, we need to
toggle it off/on when copying the initial config files since cp exits
with a different status.
---
 nixos/modules/virtualisation/libvirtd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
index 537db537279a..2f067b5f07b0 100644
--- a/nixos/modules/virtualisation/libvirtd.nix
+++ b/nixos/modules/virtualisation/libvirtd.nix
@@ -308,7 +308,9 @@ in
             libvirt/nwfilter/*.xml );
         do
             mkdir -p /var/lib/$(dirname $i) -m 755
+            set +e
             cp -npd ${cfg.package}/var/lib/$i /var/lib/$i
+            set -e
         done
 
         # Copy generated qemu config to libvirt directory
