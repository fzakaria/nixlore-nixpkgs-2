From: "lois.postula" <lois.postula@foresightmining.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixosTests.vault-ssh-helper: init
Date: Sat, 02 Sep 2023 16:46:44 +0000
Message-ID: <252973.patch.3470680efaae@nixpkgs.nixlore.dev>
In-Reply-To: <252973@nixpkgs.nixlore.dev>
References: <252973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252973/commits/3470680efaae9be8b433eb51ecca14a95fd2179e
X-GitHub-Login: loispostula
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix        |  1 +
 nixos/tests/vault-ssh-helper.nix | 38 ++++++++++++++++++++++++++++++++
 2 files changed, 39 insertions(+)
 create mode 100644 nixos/tests/vault-ssh-helper.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c1e124bda5c7a..940ed07c8a28c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -846,6 +846,7 @@ in {
   vault-agent = handleTest ./vault-agent.nix {};
   vault-dev = handleTest ./vault-dev.nix {};
   vault-postgresql = handleTest ./vault-postgresql.nix {};
+  vault-ssh-helper = handleTest ./vault-ssh-helper.nix {};
   vaultwarden = handleTest ./vaultwarden.nix {};
   vector = handleTest ./vector.nix {};
   vengi-tools = handleTest ./vengi-tools.nix {};
diff --git a/nixos/tests/vault-ssh-helper.nix b/nixos/tests/vault-ssh-helper.nix
new file mode 100644
index 0000000000000..67edd819a1b33
--- /dev/null
+++ b/nixos/tests/vault-ssh-helper.nix
@@ -0,0 +1,38 @@
+import ./make-test-python.nix ({ pkgs, ... }:
+{
+  name = "vault-ssh-helper";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ lpostula ];
+  };
+  nodes.machine = { pkgs, config, ... }: {
+    environment.systemPackages = [ pkgs.vault pkgs.vault-ssh-helper ];
+    environment.variables.VAULT_ADDR = "http://127.0.0.1:8200";
+    environment.variables.VAULT_TOKEN = "phony-secret";
+
+    services.vault = {
+      enable = true;
+      dev = true;
+      devRootTokenID = config.environment.variables.VAULT_TOKEN;
+    };
+  };
+
+  testScript = let
+    config = pkgs.writeText "config.hcl" ''
+      vault_addr = "http://127.0.0.1:8200"
+      tls_skip_verify = false
+      ssh_mount_point = "ssh"
+      allowed_roles = "*"
+    '';
+  in ''
+    import json
+    start_all()
+    machine.wait_for_unit("multi-user.target")
+    machine.wait_for_unit("vault.service")
+    machine.wait_for_open_port(8200)
+    out = machine.succeed("vault status -format=json")
+    status = json.loads(out)
+    assert status.get("initialized") == True
+    machine.succeed("vault secrets enable ssh")
+    machine.succeed("vault-ssh-helper -dev -verify-only -config=${config}")
+  '';
+})
