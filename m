From: "Bryan A. S" <bryanasdev000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] nixos/etcd: add option to set package
Date: Wed, 17 Nov 2021 01:06:33 +0000
Message-ID: <146331.patch.8c145ae7c2bf@nixpkgs.nixlore.dev>
In-Reply-To: <146331@nixpkgs.nixlore.dev>
References: <146331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146331/commits/8c145ae7c2bfeaa5ca0f791ae1cdbf717643ab1b
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/etcd.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/etcd.nix b/nixos/modules/services/misc/etcd.nix
index c4ea2974c43f..6e165328bfb8 100644
--- a/nixos/modules/services/misc/etcd.nix
+++ b/nixos/modules/services/misc/etcd.nix
@@ -15,6 +15,12 @@ in {
       type = types.bool;
     };
 
+    package = mkOption {
+      description = "Which etcd derivation to use.";
+      default = pkgs.etcd;
+      type = types.package;
+    };
+
     name = mkOption {
       description = "Etcd unique node name.";
       default = config.networking.hostName;
@@ -192,7 +198,7 @@ in {
       };
     };
 
-    environment.systemPackages = [ pkgs.etcd ];
+    environment.systemPackages = [ cfg.package ];
 
     users.users.etcd = {
       isSystemUser = true;
