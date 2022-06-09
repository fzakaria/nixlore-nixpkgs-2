From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/release.nix: expose a `kexec.$system` attribute
Date: Thu, 09 Jun 2022 09:49:08 +0000
Message-ID: <177010.patch.cdaaf95e206c@nixpkgs.nixlore.dev>
In-Reply-To: <177010@nixpkgs.nixlore.dev>
References: <177010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177010/commits/cdaaf95e206c295404b189882db2f7d294d2cbe8
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/release.nix b/nixos/release.nix
index e0d782bcaec3..beafdf9ff5bc 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -151,6 +151,13 @@ in rec {
   # Build the initial ramdisk so Hydra can keep track of its size over time.
   initialRamdisk = buildFromConfig ({ ... }: { }) (config: config.system.build.initialRamdisk);
 
+  kexec = forMatchingSystems supportedSystems (system: (import lib/eval-config.nix {
+    inherit system;
+    modules = [
+      ./modules/installer/netboot/netboot-minimal.nix
+    ];
+  }).config.system.build.kexecTree);
+
   netboot = forMatchingSystems supportedSystems (system: makeNetboot {
     module = ./modules/installer/netboot/netboot-minimal.nix;
     inherit system;
