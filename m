From: "Johan Thomsen" <jth@dbc.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kubernetes: improvements to default node taints
Date: Wed, 12 Jan 2022 09:05:47 +0000
Message-ID: <154721.patch.81d1277a9829@nixpkgs.nixlore.dev>
In-Reply-To: <154721@nixpkgs.nixlore.dev>
References: <154721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154721/commits/81d1277a982996dd5d89eb82e00f76635af3e483
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Make the taint "value" optional:

Not all taints take the form of key=value:effect.
The "kubectl cordon" taint for example has no "value":
node.kubernetes.io/unschedulable:NoSchedule

- Fix unschedulable mkDefault for role == ["master"]:

When not using the "roles"-feature of the module (cfg.roles being empty) the
predicate "all (r: r == "master") cfg.roles" will always yield true.
---
 nixos/modules/services/cluster/kubernetes/default.nix | 2 +-
 nixos/modules/services/cluster/kubernetes/kubelet.nix | 5 +++--
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/cluster/kubernetes/default.nix b/nixos/modules/services/cluster/kubernetes/default.nix
index 35ec99d83c84..2612fdabddc6 100644
--- a/nixos/modules/services/cluster/kubernetes/default.nix
+++ b/nixos/modules/services/cluster/kubernetes/default.nix
@@ -231,7 +231,7 @@ in {
     })
 
 
-    (mkIf (all (el: el == "master") cfg.roles) {
+    (mkIf (cfg.roles == ["master"]) {
       # if this node is only a master make it unschedulable by default
       services.kubernetes.kubelet.unschedulable = mkDefault true;
     })
diff --git a/nixos/modules/services/cluster/kubernetes/kubelet.nix b/nixos/modules/services/cluster/kubernetes/kubelet.nix
index af3a5062febc..47f8ac818607 100644
--- a/nixos/modules/services/cluster/kubernetes/kubelet.nix
+++ b/nixos/modules/services/cluster/kubernetes/kubelet.nix
@@ -41,7 +41,8 @@ let
       };
       value = mkOption {
         description = "Value of taint.";
-        type = str;
+        default = null;
+        type = nullOr str;
       };
       effect = mkOption {
         description = "Effect of taint.";
@@ -51,7 +52,7 @@ let
     };
   };
 
-  taints = concatMapStringsSep "," (v: "${v.key}=${v.value}:${v.effect}") (mapAttrsToList (n: v: v) cfg.taints);
+  taints = concatMapStringsSep "," (v: "${v.key}${lib.optionalString (v.value != null) "=${v.value}"}:${v.effect}") (mapAttrsToList (n: v: v) cfg.taints);
 in
 {
   imports = [
