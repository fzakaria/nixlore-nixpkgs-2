From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/79] nixos/container-migration-test: confirm that nixos-container is still usable after switching to the new API
Date: Tue, 05 Oct 2021 19:46:55 +0000
Message-ID: <140669.patch.6467ce6f5e78@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/6467ce6f5e78dbfd761d22f59d02e6fc2d3c11ba
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/container-migration.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/tests/container-migration.nix b/nixos/tests/container-migration.nix
index fa3df7c96b81..d23df0bab7d2 100644
--- a/nixos/tests/container-migration.nix
+++ b/nixos/tests/container-migration.nix
@@ -77,6 +77,14 @@ in {
         interfaces.eth0.useDHCP = true;
       };
 
+      # Also check if old containers can co-exist
+      containers.test3 = {
+        privateNetwork = true;
+        hostAddress = "10.232.13.1";
+        localAddress = "10.232.13.2";
+        config = {};
+      };
+
       systemd.nspawn.test1.networkConfig.MACVLAN = "eth1";
 
       systemd.network.networks."40-eth0".linkConfig.RequiredForOnline = "no";
@@ -217,6 +225,10 @@ in {
             "systemd-run -M test2 --pty --quiet -- /bin/sh --login -c 'cat /root/tmpfile | grep foobar'"
         )
 
+        legacy.succeed("nixos-container start test3")
+        legacy.succeed("ping 10.232.13.1 -c3 >&2")
+        legacy.succeed("ping 10.232.13.2 -c3 >&2")
+
     legacy.succeed("machinectl poweroff test1")
     legacy.succeed("machinectl poweroff test2")
 
