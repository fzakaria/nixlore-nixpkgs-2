From: "Bryan A. S" <bryanasdev000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/etcd: add option to set package
Date: Sat, 13 Nov 2021 21:31:33 +0000
Message-ID: <145795.patch.8ab289e21e09@nixpkgs.nixlore.dev>
In-Reply-To: <145795@nixpkgs.nixlore.dev>
References: <145795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145795/commits/8ab289e21e09a3e354c24d0db7f99500107a6b29
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/etcd.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/etcd.nix b/nixos/modules/services/misc/etcd.nix
index c4ea091a0380..4757f5fb6121 100644
--- a/nixos/modules/services/misc/etcd.nix
+++ b/nixos/modules/services/misc/etcd.nix
@@ -14,6 +14,12 @@ in {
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
@@ -184,7 +190,7 @@ in {
       };
     };
 
-    environment.systemPackages = [ pkgs.etcd ];
+    environment.systemPackages = [ cfg.package ];
 
     users.users.etcd = {
       isSystemUser = true;
