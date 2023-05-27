From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] etcd: use etcd_3_5, etcd_3_3: mark vulnerable to CVE-2023-32082
Date: Sat, 27 May 2023 10:24:27 +0000
Message-ID: <233678.rc1207859010@nixpkgs.nixlore.dev>
In-Reply-To: <233678.rc1207851740@nixpkgs.nixlore.dev>
References: <233678@nixpkgs.nixlore.dev> <233678.rc1207851740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233678#discussion_r1207859010
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/etcd-cluster.nix b/nixos/tests/etcd-cluster.nix
> @@ -86,14 +86,16 @@ import ./make-test-python.nix ({ pkgs, ... } : let
> [...]
> +      ETCD_CA_FILE = "${ca_pem}";
> +      ETCDCTL_ENDPOINTS = "https://127.0.0.1:2379";
>      };
>  
>      networking.firewall.allowedTCPPorts = [ 2380 ];
>    };
> +
> +  etcdctl_cli = "etcdctl --cacert=${ca_pem} --cert=${etcd_cert} --key=${etcd_key}";

```diff
diff --git a/nixos/tests/etcd-cluster.nix b/nixos/tests/etcd-cluster.nix
index 8c9b2346922..f1ae2986869 100644
--- a/nixos/tests/etcd-cluster.nix
+++ b/nixos/tests/etcd-cluster.nix
@@ -86,6 +86,9 @@ import ./make-test-python.nix ({ pkgs, ... } : let
     };
 
     environment.variables = {
+      ETCDCTL_CACERT = "${ca_pem}";
+      ETCDCTL_CERT = "${etcd_cert}";
+      ETCDCTL_KEY = "${etcd_key}";
       ETCD_CERT_FILE = "${etcd_client_cert}";
       ETCD_KEY_FILE = "${etcd_client_key}";
       ETCD_CA_FILE = "${ca_pem}";
@@ -94,8 +97,6 @@ import ./make-test-python.nix ({ pkgs, ... } : let
 
     networking.firewall.allowedTCPPorts = [ 2380 ];
   };
-
-  etcdctl_cli = "etcdctl --cacert=${ca_pem} --cert=${etcd_cert} --key=${etcd_key}";
 in {
   name = "etcd-cluster";
 
@@ -136,21 +137,21 @@ in {
         node2.start()
         node1.wait_for_unit("etcd.service")
         node2.wait_for_unit("etcd.service")
-        node2.wait_until_succeeds("${etcdctl_cli} endpoint status")
-        node1.succeed("${etcdctl_cli} put /foo/bar 'Hello world'")
-        node2.succeed("${etcdctl_cli} get /foo/bar | grep 'Hello world'")
+        node2.wait_until_succeeds("etcdctl endpoint status")
+        node1.succeed("etcdctl put /foo/bar 'Hello world'")
+        node2.succeed("etcdctl get /foo/bar | grep 'Hello world'")
 
     with subtest("should add another member"):
-        node1.wait_until_succeeds("${etcdctl_cli} member add node3 --peer-urls=https://node3:2380")
+        node1.wait_until_succeeds("etcdctl member add node3 --peer-urls=https://node3:2380")
         node3.start()
         node3.wait_for_unit("etcd.service")
-        node3.wait_until_succeeds("${etcdctl_cli} member list | grep 'node3'")
-        node3.succeed("${etcdctl_cli} endpoint status")
+        node3.wait_until_succeeds("etcdctl member list | grep 'node3'")
+        node3.succeed("etcdctl endpoint status")
 
     with subtest("should survive member crash"):
         node3.crash()
-        node1.succeed("${etcdctl_cli} endpoint status")
-        node1.succeed("${etcdctl_cli} put /foo/bar 'Hello degraded world'")
-        node1.succeed("${etcdctl_cli} get /foo/bar | grep 'Hello degraded world'")
+        node1.succeed("etcdctl endpoint status")
+        node1.succeed("etcdctl put /foo/bar 'Hello degraded world'")
+        node1.succeed("etcdctl get /foo/bar | grep 'Hello degraded world'")
   '';
 })

```
