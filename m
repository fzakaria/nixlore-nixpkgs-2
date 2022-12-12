From: "Juuso Haavisto" <juuso@mail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] etcd: add package option
Date: Mon, 12 Dec 2022 19:53:45 +0000
Message-ID: <205827.patch.cdbb53297d3c@nixpkgs.nixlore.dev>
In-Reply-To: <205827@nixpkgs.nixlore.dev>
References: <205827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205827/commits/cdbb53297d3c0ca021bfe2c078c1d7a5eab758e4
X-GitHub-Login: jhvst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/etcd.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/etcd.nix b/nixos/modules/services/misc/etcd.nix
index 3343e94778a2..e1c44aca3fd7 100644
--- a/nixos/modules/services/misc/etcd.nix
+++ b/nixos/modules/services/misc/etcd.nix
@@ -147,6 +147,16 @@ in {
       default = "/var/lib/etcd";
       description = lib.mdDoc "Etcd data directory.";
     };
+
+    package = mkOption {
+      type = types.package;
+      default = pkgs.etcd;
+      defaultText = literalExpression "pkgs.etcd";
+      description = lib.mdDoc ''
+        The etcd package to use. Users of coredns and similar may
+        wish to more recent version here, such as pkgs.etcd_3_5.
+      '';
+    };
   };
 
   config = mkIf cfg.enable {
@@ -186,13 +196,13 @@ in {
 
       serviceConfig = {
         Type = "notify";
-        ExecStart = "${pkgs.etcd}/bin/etcd";
+        ExecStart = "${cfg.package}/bin/etcd";
         User = "etcd";
         LimitNOFILE = 40000;
       };
     };
 
-    environment.systemPackages = [ pkgs.etcd ];
+    environment.systemPackages = [ cfg.package ];
 
     users.users.etcd = {
       isSystemUser = true;
