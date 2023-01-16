From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: add missing python library
Date: Mon, 16 Jan 2023 18:29:00 +0000
Message-ID: <210705.c1384423539@nixpkgs.nixlore.dev>
In-Reply-To: <210705@nixpkgs.nixlore.dev>
References: <210705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210705#issuecomment-1384423539
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to make a test out of this, but the cluster remains healthy and the dashboard does not start listening on the given port.

```patch
diff --git a/nixos/tests/ceph-multi-node.nix b/nixos/tests/ceph-multi-node.nix
index 556546beee7..b8e17bee211 100644
--- a/nixos/tests/ceph-multi-node.nix
+++ b/nixos/tests/ceph-multi-node.nix
@@ -215,6 +215,17 @@ let
     monA.wait_until_succeeds("ceph osd stat | grep -e '3 osds: 3 up[^,]*, 3 in'")
     monA.wait_until_succeeds("ceph -s | grep 'mgr: ${cfg.monA.name}(active,'")
     monA.wait_until_succeeds("ceph -s | grep 'HEALTH_OK'")
+
+    # Enable the dashboard and recheck health
+    monA.succeed("ceph mgr module enable dashboard")
+    monA.succeed("ceph config set mgr mgr/dashboard/${cfg.monA.name}/server_port 8080")
+    monA.log(monA.execute("ceph -s")[1])
+    monA.sleep(10)
+    monA.log(monA.execute("ceph -s")[1])
+    monA.wait_for_open_port(8080)
+    monA.log(monA.execute("ss -lpn | grep 8080")[1])
+    monA.wait_until_succeeds("curl -q -fail http://localhost:8080")
+    monA.wait_until_succeeds("ceph -s | grep 'HEALTH_OK'")
   '';
 in {
   name = "basic-multi-node-ceph-cluster";
