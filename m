From: "Rvfg" <i@rvf6.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nftables: add a test
Date: Tue, 29 Nov 2022 14:15:35 +0000
Message-ID: <203606.patch.1ebc5851e2b2@nixpkgs.nixlore.dev>
In-Reply-To: <203606@nixpkgs.nixlore.dev>
References: <203606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203606/commits/1ebc5851e2b2df782f913cbbea1b1297bd4c2cde
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/nftables.nix  | 78 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 79 insertions(+)
 create mode 100644 nixos/tests/nftables.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 726884d7cd9c..dcdd45be9051 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -427,6 +427,7 @@ in {
   # TODO: Test nfsv3 + Kerberos
   nfs3 = handleTest ./nfs { version = 3; };
   nfs4 = handleTest ./nfs { version = 4; };
+  nftables = handleTest ./nftables.nix {};
   nghttpx = handleTest ./nghttpx.nix {};
   nginx = handleTest ./nginx.nix {};
   nginx-auth = handleTest ./nginx-auth.nix {};
diff --git a/nixos/tests/nftables.nix b/nixos/tests/nftables.nix
new file mode 100644
index 000000000000..c86b73443efd
--- /dev/null
+++ b/nixos/tests/nftables.nix
@@ -0,0 +1,78 @@
+# Test the nftables module.
+
+import ./make-test-python.nix ( { pkgs, ... } : {
+  name = "nftables";
+
+  nodes =
+    {
+      walled = { ... }:
+        {
+          networking.firewall.enable = false;
+          networking.nftables = {
+            enable = true;
+            ruleset = ''
+              table inet nixos_fw {
+                chain input {
+                  type filter hook input priority filter; policy drop;
+                  ct state vmap { invalid : drop, established : accept, related : accept }
+                  tcp dport 80 accept
+                }
+              }
+            '';
+            stopRuleset = ''
+              table inet nixos_fw
+              delete table inet nixos_fw
+            '';
+          };
+          services.httpd.enable = true;
+          services.httpd.adminAddr = "foo@example.org";
+        };
+
+      attacker = { ... }:
+        {
+          networking.firewall.enable = false;
+          networking.nftables.enable = false;
+        };
+    };
+
+  testScript = { nodes, ... }:
+  let
+    customRuleset = pkgs.writeText "custom-ruleset" ''
+      table inet custom {
+        chain custom_input {
+          type filter hook input priority filter; policy accept;
+          tcp dport 80 drop
+        }
+      }
+    '';
+  in ''
+    start_all()
+
+    walled.wait_for_unit("nftables")
+    walled.wait_for_unit("httpd")
+    attacker.wait_for_unit("network.target")
+
+    # Connections should succeed.
+    attacker.succeed("curl -v http://walled/ >&2")
+
+    # Insert a rule. Connections should fail.
+    walled.succeed("nft insert rule inet nixos_fw input tcp dport 80 drop")
+    attacker.fail("curl --fail --connect-timeout 2 http://walled/ >&2")
+
+    # Reload nftables. Connections should succeed.
+    walled.succeed("systemctl reload nftables.service")
+    attacker.succeed("curl -v http://walled/ >&2")
+
+    # Load a custom ruleset. Connections should fail.
+    walled.succeed("nft -f ${customRuleset}")
+    attacker.fail("curl --fail --connect-timeout 2 http://walled/ >&2")
+
+    # Reload nftables. Custom ruleset should exist.
+    walled.succeed("systemctl reload nftables.service")
+    attacker.fail("curl --fail --connect-timeout 2 http://walled/ >&2")
+
+    # Stop nftables. Custom ruleset should still exist.
+    walled.stop_job("nftables")
+    attacker.fail("curl --fail --connect-timeout 2 http://walled/ >&2")
+  '';
+})
