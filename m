From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] consul.passthru.tests: Refactor: Extract function
Date: Thu, 18 Jun 2020 01:27:54 +0000
Message-ID: <90701.patch.bcdac2e2fdfe@nixpkgs.nixlore.dev>
In-Reply-To: <90701@nixpkgs.nixlore.dev>
References: <90701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90701/commits/bcdac2e2fdfe5144a7752f85489d37532a1b332e
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/consul.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/consul.nix b/nixos/tests/consul.nix
index c6f2ac8b2f6c..3e26dcad2cae 100644
--- a/nixos/tests/consul.nix
+++ b/nixos/tests/consul.nix
@@ -128,10 +128,18 @@ in {
             )
 
 
+    def wait_for_all_machines_alive():
+        """
+        Note that Serf-"alive" does not mean "Raft"-healthy;
+        see `wait_for_healthy_servers()` for that instead.
+        """
+        for m in machines:
+            m.wait_until_succeeds("[ $(consul members | grep -o alive | wc -l) == 5 ]")
+
+
     wait_for_healthy_servers()
     # Also wait for clients to be alive.
-    for m in machines:
-        m.wait_until_succeeds("[ $(consul members | grep -o alive | wc -l) == 5 ]")
+    wait_for_all_machines_alive()
 
     client1.succeed("consul kv put testkey 42")
     client2.succeed("[ $(consul kv get testkey) == 42 ]")
