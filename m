From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/etcd: add package option
Date: Wed, 23 Nov 2022 23:29:59 +0000
Message-ID: <202611.patch.ec11c84a1d0f@nixpkgs.nixlore.dev>
In-Reply-To: <202611@nixpkgs.nixlore.dev>
References: <202611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202611/commits/ec11c84a1d0f2a84f0cdbd92443124729bddd9c3
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/etcd.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/etcd.nix b/nixos/modules/services/misc/etcd.nix
index 3343e94778a2..f494a71d34d9 100644
--- a/nixos/modules/services/misc/etcd.nix
+++ b/nixos/modules/services/misc/etcd.nix
@@ -97,6 +97,16 @@ in {
       type = types.nullOr types.path;
     };
 
+    package = mkOption {
+      default = pkgs.etcd;
+      defaultText = literalExpression "pkgs.etcd";
+      type = types.package;
+      example = literalExpression "pkgs.etcd";
+      description = lib.mdDoc ''
+        Which etcd package to be installed: `pkgs.etcd`
+      '';
+    };
+
     peerCertFile = mkOption {
       description = lib.mdDoc "Cert file to use for peer to peer communication";
       default = cfg.certFile;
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
