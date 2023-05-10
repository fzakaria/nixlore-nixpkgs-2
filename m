From: "Arian van Putten" <arian@mercury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modules/rosetta: configure nix build sandbox to use rosetta
Date: Wed, 10 May 2023 18:29:41 +0000
Message-ID: <231140.patch.a33d03293934@nixpkgs.nixlore.dev>
In-Reply-To: <231140@nixpkgs.nixlore.dev>
References: <231140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231140/commits/a33d0329393471ab9ca79cae700cb9f5b750de76
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this we can do x86_64 builds on aarch64
---
 nixos/modules/virtualisation/rosetta.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/rosetta.nix b/nixos/modules/virtualisation/rosetta.nix
index 109b114d649c..ee811b571b8f 100644
--- a/nixos/modules/virtualisation/rosetta.nix
+++ b/nixos/modules/virtualisation/rosetta.nix
@@ -50,11 +50,19 @@ in
       }
     ];
 
-    fileSystems."${cfg.mountPoint}" =  {
+    fileSystems."${cfg.mountPoint}" = {
       device = cfg.mountTag;
       fsType = "virtiofs";
     };
 
+
+    nix.settings = {
+      extra-platforms = [ "x86_64-linux" ];
+      extra-sandbox-paths =  [
+        "/run/binfmt"
+        cfg.mountPoint
+      ];
+    };
     boot.binfmt.registrations.rosetta = {
       interpreter = "${cfg.mountPoint}/rosetta";
 
