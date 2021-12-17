From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] flake.nix: lib.nixosSystem: Set system.build.vm* with lib.mkDefault
Date: Fri, 17 Dec 2021 12:24:03 +0000
Message-ID: <151082.patch.a0ad8dcd354c@nixpkgs.nixlore.dev>
In-Reply-To: <151082@nixpkgs.nixlore.dev>
References: <151082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151082/commits/a0ad8dcd354c67f084511e4ae78a27af83df95fd
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will help anyone who imports the qemu module themselves, to
avoid a collision.
---
 flake.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/flake.nix b/flake.nix
index d1ec53f59315..3060ffdd649e 100644
--- a/flake.nix
+++ b/flake.nix
@@ -47,8 +47,8 @@
                   system.nixos.revision = final.mkIf (self ? rev) self.rev;
 
                   system.build = {
-                    vm = config.virtualisation.vmVariant.system.build.vm;
-                    vmWithBootLoader = config.virtualisation.vmVariantWithBootLoader.system.build.vm;
+                    vm = lib.mkDefault config.virtualisation.vmVariant.system.build.vm;
+                    vmWithBootLoader = lib.mkDefault config.virtualisation.vmVariantWithBootLoader.system.build.vm;
                   };
                 })
               ];
