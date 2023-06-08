From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] nixosTests.systemd-initrd-networkd-ssh: mount the host Nix store
Date: Thu, 08 Jun 2023 16:21:07 +0000
Message-ID: <236692.patch.96ea3bfddbea@nixpkgs.nixlore.dev>
In-Reply-To: <236692@nixpkgs.nixlore.dev>
References: <236692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236692/commits/96ea3bfddbea346652db72077c8875820990b476
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same rationale as caf6f41e2e1.

(cherry picked from commit e190364fd72815d636bc2c7a48752155643f75fc)
---
 nixos/tests/systemd-initrd-networkd-ssh.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/systemd-initrd-networkd-ssh.nix b/nixos/tests/systemd-initrd-networkd-ssh.nix
index 943552613be9..526aa16efdd7 100644
--- a/nixos/tests/systemd-initrd-networkd-ssh.nix
+++ b/nixos/tests/systemd-initrd-networkd-ssh.nix
@@ -10,6 +10,8 @@ import ./make-test-python.nix ({ lib, ... }: {
       virtualisation = {
         emptyDiskImages = [ 4096 ];
         useBootLoader = true;
+        # Booting off the encrypted disk requires an available init script from the Nix store
+        mountHostNixStore = true;
         useEFIBoot = true;
       };
 
