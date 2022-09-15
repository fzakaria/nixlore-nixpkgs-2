From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nixos/plasma-bigscreen: enable uinput correctly
Date: Thu, 15 Sep 2022 17:05:18 +0000
Message-ID: <191357.patch.37a64594bde3@nixpkgs.nixlore.dev>
In-Reply-To: <191357@nixpkgs.nixlore.dev>
References: <191357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191357/commits/37a64594bde38d4b3dda3298f826642b6131bfd9
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required for plasma-remotecontrollers to actually work.
Make sure to also add your user to the `uinput` group.
---
 nixos/modules/services/x11/desktop-managers/plasma5.nix | 4 +++-
 nixos/tests/plasma-bigscreen.nix                        | 2 ++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
index aa1359bf3584..44faa19bc22a 100644
--- a/nixos/modules/services/x11/desktop-managers/plasma5.nix
+++ b/nixos/modules/services/x11/desktop-managers/plasma5.nix
@@ -623,7 +623,9 @@ in
         ];
 
       services.xserver.displayManager.sessionPackages = [ pkgs.plasma5Packages.plasma-bigscreen ];
-      services.udev.packages = [ pkgs.plasma5Packages.plasma-remotecontrollers ];
+
+      # required for plasma-remotecontrollers to work correctly
+      hardware.uinput.enable = true;
     })
   ];
 }
diff --git a/nixos/tests/plasma-bigscreen.nix b/nixos/tests/plasma-bigscreen.nix
index ab459b6bffbe..1c61cafcbff3 100644
--- a/nixos/tests/plasma-bigscreen.nix
+++ b/nixos/tests/plasma-bigscreen.nix
@@ -18,6 +18,8 @@ import ./make-test-python.nix ({ pkgs, ...} :
       enable = true;
       user = "alice";
     };
+
+    users.users.alice.extraGroups = ["uinput"];
   };
 
   testScript = { nodes, ... }: let
